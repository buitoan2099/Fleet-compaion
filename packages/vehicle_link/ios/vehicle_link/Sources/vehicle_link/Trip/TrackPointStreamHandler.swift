import Foundation

/// Đẩy điểm live lên Dart – chỉ để vẽ. Không có người nghe thì bỏ: điểm đã nằm
/// trong journal, Dart đọc bù bằng readTrackPoints.
final class TrackPointStreamHandler: StreamTrackPointsStreamHandler {
    private var sink: PigeonEventSink<TrackPoint>?

    override func onListen(withArguments arguments: Any?, sink: PigeonEventSink<TrackPoint>) {
        self.sink = sink
    }

    override func onCancel(withArguments arguments: Any?) {
        sink = nil
    }

    /// Gọi trên main thread.
    func send(_ point: TrackPoint) {
        sink?.success(point)
    }
}
