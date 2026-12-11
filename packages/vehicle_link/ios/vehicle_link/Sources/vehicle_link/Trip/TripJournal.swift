import Foundation

/// Nhật ký điểm của MỘT chuyến: mỗi dòng = CSV 7 trường + "|" + CRC32 hex + "\n"
/// (cùng định dạng bản Kotlin).
///
/// Chỉ ghi nối → crash giữa lúc ghi chỉ hỏng dòng cuối; khi đọc bỏ phần sau "\n"
/// cuối cùng và dòng sai CRC. Không thread-safe: một đối tượng chỉ dùng trên một thread.
final class TripJournal {
    static let syncEvery = 5
    private static let fields = 7

    private let url: URL
    private var handle: FileHandle?
    private var unsynced = 0
    private var cachedLastSeq: Int64?

    init(url: URL) {
        self.url = url
    }

    /// Thư mục Application Support: không bị hệ thống dọn như Caches; Data Protection
    /// mặc định (`completeUntilFirstUserAuthentication`) → ghi được khi khoá màn hình.
    static func forTrip(_ tripId: String) throws -> TripJournal {
        TripJournal(url: try fileURL(tripId))
    }

    static func directory() throws -> URL {
        let dir = try FileManager.default
            .url(for: .applicationSupportDirectory, in: .userDomainMask, appropriateFor: nil, create: true)
            .appendingPathComponent("trips", isDirectory: true)
        try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    static func fileURL(_ tripId: String) throws -> URL {
        try directory().appendingPathComponent("\(tripId).\(fileExtension)")
    }

    /// Id các chuyến còn file journal.
    static func listTripIds() throws -> [String] {
        try FileManager.default
            .contentsOfDirectory(at: directory(), includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == fileExtension }
            .map { $0.deletingPathExtension().lastPathComponent }
    }

    private static let fileExtension = "journal"

    /// seq của điểm cuối đã ghi (0 = chưa có). Đọc từ file lần đầu → mở lại vẫn nối tiếp.
    var lastSeq: Int64 {
        if let cachedLastSeq { return cachedLastSeq }
        let value = (try? readAfter(0, limit: .max).last?.seq) ?? 0
        cachedLastSeq = value
        return value
    }

    /// Giờ (ms) của điểm cuối; nil = chưa có điểm. Đọc cả file → chỉ dùng khi
    /// cần ước lượng lúc dừng ghi (hiếm), không dùng trong lúc đang ghi.
    func lastTimestampMs() -> Int64? {
        (try? readAfter(0, limit: .max).last)?.timestampMs
    }

    func append(
        lat: Double, lng: Double, speed: Double?, heading: Double?,
        accuracy: Double?, timestampMs: Int64
    ) throws -> TrackPoint {
        let point = TrackPoint(
            seq: lastSeq + 1, lat: lat, lng: lng, speedMps: speed,
            headingDeg: heading, accuracyM: accuracy, timestampMs: timestampMs)
        let fields: [String] = [
            "\(point.seq)", "\(lat)", "\(lng)",
            speed.map { "\($0)" } ?? "",
            heading.map { "\($0)" } ?? "",
            accuracy.map { "\($0)" } ?? "",
            "\(timestampMs)",
        ]
        let body = fields.joined(separator: ",")
        let handle = try openForAppend()
        // Một lần write cho cả dòng; FileHandle không đệm ở tầng app.
        try handle.write(contentsOf: Data("\(body)|\(Self.crc32(body))\n".utf8))
        cachedLastSeq = point.seq
        unsynced += 1
        if unsynced >= Self.syncEvery { try sync() }
        return point
    }

    /// fsync: chỉ cần khi MÁY tắt đột ngột; process chết thì OS vẫn giữ dữ liệu đã write.
    func sync() throws {
        try handle?.synchronize()
        unsynced = 0
    }

    func close() {
        try? sync()
        try? handle?.close()
        handle = nil
    }

    /// Điểm có seq > [afterSeq], tối đa [limit] điểm, theo thứ tự seq.
    func readAfter(_ afterSeq: Int64, limit: Int) throws -> [TrackPoint] {
        guard limit > 0, FileManager.default.fileExists(atPath: url.path) else { return [] }
        let text = String(decoding: try Data(contentsOf: url), as: UTF8.self)
        guard let lastNewline = text.lastIndex(of: "\n") else { return [] }
        var result: [TrackPoint] = []
        for line in text[..<lastNewline].split(separator: "\n") {
            guard let point = Self.parse(line), point.seq > afterSeq else { continue }
            result.append(point)
            if result.count >= limit { break }
        }
        return result
    }

    private func openForAppend() throws -> FileHandle {
        if let handle { return handle }
        if !FileManager.default.fileExists(atPath: url.path) {
            FileManager.default.createFile(atPath: url.path, contents: nil)
        }
        let h = try FileHandle(forWritingTo: url)
        try h.seekToEnd()
        handle = h
        return h
    }

    private static func parse(_ line: Substring) -> TrackPoint? {
        guard let bar = line.lastIndex(of: "|") else { return nil }
        let body = String(line[..<bar])
        guard crc32(body) == line[line.index(after: bar)...] else { return nil }
        let f = body.split(separator: ",", omittingEmptySubsequences: false)
        guard f.count == fields,
            let seq = Int64(f[0]), let lat = Double(f[1]), let lng = Double(f[2]),
            let ts = Int64(f[6])
        else { return nil }
        return TrackPoint(
            seq: seq, lat: lat, lng: lng, speedMps: Double(f[3]),
            headingDeg: Double(f[4]), accuracyM: Double(f[5]), timestampMs: ts)
    }

    // CRC32 chuẩn (đa thức 0xEDB88320) – giống java.util.zip.CRC32 bên Kotlin.
    private static let crcTable: [UInt32] = (0..<256).map { i -> UInt32 in
        var c = UInt32(i)
        for _ in 0..<8 { c = (c & 1) != 0 ? 0xEDB8_8320 ^ (c >> 1) : c >> 1 }
        return c
    }

    static func crc32(_ s: String) -> String {
        var crc: UInt32 = 0xFFFF_FFFF
        for byte in s.utf8 {
            crc = crcTable[Int((crc ^ UInt32(byte)) & 0xFF)] ^ (crc >> 8)
        }
        return String(crc ^ 0xFFFF_FFFF, radix: 16)
    }
}
