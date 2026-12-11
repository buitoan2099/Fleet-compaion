package com.demo.vehicle_link.trip

import com.demo.vehicle_link.TrackPoint
import java.io.File
import java.io.FileOutputStream
import java.util.zip.CRC32

/**
 * Nhật ký điểm của MỘT chuyến: mỗi dòng = CSV 7 trường + "|" + CRC32 hex + "\n".
 *
 * Chỉ ghi nối → crash giữa lúc ghi chỉ hỏng dòng cuối; khi đọc bỏ phần sau "\n"
 * cuối cùng và dòng sai CRC, các dòng trước vẫn đúng.
 *
 * Không thread-safe: chỉ dùng từ một thread (thread ghi của [TripRecorder]).
 */
class TripJournal(private val file: File) {
    private var out: FileOutputStream? = null
    private var unsynced = 0

    private val initialLast = readAfter(0, Int.MAX_VALUE).lastOrNull()

    /** seq của điểm cuối đã ghi (0 = chưa có). Đọc lại từ file → process khởi động lại vẫn nối tiếp seq. */
    var lastSeq: Long = initialLast?.seq ?: 0
        private set

    /** Giờ (ms) của điểm cuối đã ghi; null = chưa có điểm. */
    var lastTimestampMs: Long? = initialLast?.timestampMs
        private set

    fun append(
        lat: Double,
        lng: Double,
        speedMps: Double?,
        headingDeg: Double?,
        accuracyM: Double?,
        timestampMs: Long,
    ): TrackPoint {
        val point = TrackPoint(
            seq = lastSeq + 1,
            lat = lat,
            lng = lng,
            speedMps = speedMps,
            headingDeg = headingDeg,
            accuracyM = accuracyM,
            timestampMs = timestampMs,
        )
        val body = listOf(
            point.seq, point.lat, point.lng, point.speedMps, point.headingDeg,
            point.accuracyM, point.timestampMs,
        ).joinToString(",") { it?.toString() ?: "" }
        val stream = out ?: FileOutputStream(file, true).also { out = it }
        // Một lần write cho cả dòng. FileOutputStream không đệm → process chết
        // ngay sau đây thì dữ liệu vẫn nằm trong bộ đệm của hệ điều hành.
        stream.write("$body|${crc(body)}\n".toByteArray())
        lastSeq = point.seq
        lastTimestampMs = point.timestampMs
        if (++unsynced >= SYNC_EVERY) sync()
        return point
    }

    /** fsync: chỉ cần cho trường hợp MÁY tắt đột ngột (hết pin), không phải process chết. */
    fun sync() {
        out?.fd?.sync()
        unsynced = 0
    }

    fun close() {
        sync()
        out?.close()
        out = null
    }

    /** Điểm có seq > [afterSeq], tối đa [limit] điểm, theo thứ tự seq. */
    fun readAfter(afterSeq: Long, limit: Int): List<TrackPoint> {
        if (!file.exists() || limit <= 0) return emptyList()
        val text = file.readText()
        val complete = text.substring(0, text.lastIndexOf('\n') + 1)
        val result = ArrayList<TrackPoint>()
        for (line in complete.lineSequence()) {
            val point = parse(line) ?: continue
            if (point.seq <= afterSeq) continue
            result += point
            if (result.size >= limit) break
        }
        return result
    }

    private fun parse(line: String): TrackPoint? {
        val bar = line.lastIndexOf('|')
        if (bar < 0) return null
        val body = line.substring(0, bar)
        if (crc(body) != line.substring(bar + 1)) return null
        val f = body.split(',')
        if (f.size != FIELDS) return null
        return TrackPoint(
            seq = f[0].toLongOrNull() ?: return null,
            lat = f[1].toDoubleOrNull() ?: return null,
            lng = f[2].toDoubleOrNull() ?: return null,
            speedMps = f[3].toDoubleOrNull(),
            headingDeg = f[4].toDoubleOrNull(),
            accuracyM = f[5].toDoubleOrNull(),
            timestampMs = f[6].toLongOrNull() ?: return null,
        )
    }

    companion object {
        const val SYNC_EVERY = 5
        private const val FIELDS = 7

        fun crc(s: String): String = CRC32().apply { update(s.toByteArray()) }.value.toString(16)

        fun forTrip(dir: File, tripId: String): TripJournal {
            dir.mkdirs()
            return TripJournal(File(dir, "$tripId.journal"))
        }
    }
}
