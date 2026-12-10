import Foundation

/// Cộng dồn quãng đường cho Live Activity – cùng quy tắc `TrackMetrics` (Dart):
/// bỏ điểm sai số > 50 m và điểm "nhảy" (vận tốc suy ra > 250 km/h).
/// Đổi ngưỡng ở Dart thì đổi cả ở đây (số trên màn khoá và trong app phải khớp).
struct TripDistance {
    static let maxAccuracyM = 50.0
    static let maxJumpKmh = 250.0

    private(set) var meters = 0.0
    private var prev: TrackPoint?

    var km: Double { meters / 1000 }

    mutating func add(_ p: TrackPoint) {
        if (p.accuracyM ?? 0) > Self.maxAccuracyM { return }
        if let prev {
            let d = Self.haversineM(prev, p)
            let seconds = Double(p.timestampMs - prev.timestampMs) / 1000
            if seconds > 0 && d / seconds * 3.6 > Self.maxJumpKmh { return }
            meters += d
        }
        prev = p
    }

    /// Đọc cả journal (ghi tiếp chuyến / mở app khi chuyến đang gián đoạn).
    static func of(journal: TripJournal) -> TripDistance {
        var result = TripDistance()
        let points = (try? journal.readAfter(0, limit: Int.max)) ?? []
        points.forEach { result.add($0) }
        return result
    }

    private static func haversineM(_ a: TrackPoint, _ b: TrackPoint) -> Double {
        func rad(_ deg: Double) -> Double { deg * .pi / 180 }
        let dLat = rad(b.lat - a.lat)
        let dLng = rad(b.lng - a.lng)
        let h = pow(sin(dLat / 2), 2) + cos(rad(a.lat)) * cos(rad(b.lat)) * pow(sin(dLng / 2), 2)
        return 2 * 6_371_000 * asin(sqrt(h))
    }
}
