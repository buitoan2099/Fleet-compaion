//
// Created by Văn Toàn on 4/12/26.
//

import Foundation

final class TelemetryStreamHandler: StreamTelemetryStreamHandler {
    private var sink: PigeonEventSink<TelemetrySnapshot>?
    private let currentSource: () -> VehicleSource?
    /// Chu kỳ tick, tính bằng giây (0.2 = 5 Hz).
    private var period: TimeInterval
    private var task: Task<Void, Never>?

    init(period: TimeInterval = 0.2, currentSource: @escaping () -> VehicleSource?) {
        self.period = period
        self.currentSource = currentSource
        super.init()
    }

    override func onListen(withArguments arguments: Any?, sink: PigeonEventSink<TelemetrySnapshot>)
    {
        self.sink = sink
        start()
    }

    override func onCancel(withArguments arguments: Any?) {
        stop()
        sink = nil
    }

    func start() {
        guard sink != nil else {
            return
        }
        stop()
        task = Task { @MainActor [weak self] in
            var next = ProcessInfo.processInfo.systemUptime  // đồng hồ đơn điệu
            while !Task.isCancelled {
                guard let self,
                    let source = self.currentSource(),
                    source.isConnected
                else {
                    break
                }  // ngắt → dừng, giữ sink
                self.sink?.success(source.snapshot())
                let now = ProcessInfo.processInfo.systemUptime
                next = max(next + self.period, now)
                try? await Task.sleep(nanoseconds: UInt64((next - now) * 1_000_000_000))
            }
        }
    }

    func stop() {
        task?.cancel()
        task = nil
    }

    func setPeriod(_ period: TimeInterval) {
        self.period = period
        if sink != nil {
            start()
        }
    }
}
