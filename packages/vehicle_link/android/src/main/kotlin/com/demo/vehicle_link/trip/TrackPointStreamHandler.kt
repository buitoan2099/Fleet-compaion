package com.demo.vehicle_link.trip

import com.demo.vehicle_link.PigeonEventSink
import com.demo.vehicle_link.StreamTrackPointsStreamHandler
import com.demo.vehicle_link.TrackPoint

/**
 * Đẩy điểm live lên Dart – chỉ để vẽ. Không có người nghe thì bỏ: điểm đã nằm
 * trong journal, Dart đọc bù bằng readTrackPoints.
 */
class TrackPointStreamHandler : StreamTrackPointsStreamHandler() {
    private var sink: PigeonEventSink<TrackPoint>? = null

    override fun onListen(p0: Any?, sink: PigeonEventSink<TrackPoint>) {
        this.sink = sink
    }

    override fun onCancel(p0: Any?) {
        sink = null
    }

    /** Gọi trên main thread. */
    fun send(point: TrackPoint) {
        sink?.success(point)
    }
}
