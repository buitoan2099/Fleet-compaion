import Flutter
import UIKit

public class VehicleLinkPlugin: NSObject, FlutterPlugin, VehicleLinkHostApi {

    private var source: VehicleSource?
    private let flutterApi: VehicleLinkFlutterApi?

    init(flutterApi: VehicleLinkFlutterApi) {
        self.flutterApi = flutterApi
        super.init()
    }

    public static func register(with registrar: FlutterPluginRegistrar) {
        let messenger = registrar.messenger()
        let instance = VehicleLinkPlugin(
            flutterApi: VehicleLinkFlutterApi(binaryMessenger: messenger))
        VehicleLinkHostApiSetup.setUp(binaryMessenger: messenger, api: instance)
        // Bắt buộc: engine chỉ gọi detachFromEngine(for:) cho plugin đã publish.
        registrar.publish(instance)
    }

    /// Engine bị huỷ: gỡ handler để native không giữ tham chiếu tới engine cũ, ngắt nguồn dữ liệu.
    public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
        VehicleLinkHostApiSetup.setUp(binaryMessenger: registrar.messenger(), api: nil)
        source?.disconnect()
        source = nil
    }

    func connect(source: SourceType, scenario: DrivingScenario) async throws {
        if source == SourceType.ble {
            throw PigeonError(code: "NOT_SUPPORTED", message: "BLE chưa hỗ trợ", details: nil)
        }
        try await Task.sleep(nanoseconds: 600_000_000)
        self.source?.disconnect()
        let sim = SimulatorSource()
        sim.connect(scenario: scenario)
        self.source = sim
        notifyConnection(connected: true, reason: nil)
    }

    func disconnect() throws {
        source?.disconnect()
        source = nil
        notifyConnection(connected: false, reason: "user")
    }

    func isConnected() throws -> Bool {
        return source?.isConnected == true
    }

    func getVehicleInfo() async throws -> VehicleInfo {
        return try requireSource().info
    }

    func readTelemetry() async throws -> TelemetrySnapshot {
        return try requireSource().snapshot()
    }

    private func requireSource() throws -> VehicleSource {
        guard let s = source, s.isConnected else {
            throw PigeonError(code: "NOT_CONNECTED", message: "Chưa kết nối xe", details: nil)
        }
        return s
    }

    private func notifyConnection(connected: Bool, reason: String?) {
        Task { @MainActor in
            do {
                try await flutterApi?.onConnectionChanged(connected: connected, reason: reason)
            } catch is CancellationError {
                // bị huỷ ≠ lỗi: bỏ qua, không log
            } catch {
                NSLog("VehicleLink: gửi trạng thái kết nối thất bại: \(error)")
            }
        }
    }
}
