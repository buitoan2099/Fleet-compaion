import CoreLocation
import Flutter
import UIKit
import UserNotifications

public class VehicleLinkPlugin: NSObject, FlutterPlugin, FlutterSceneLifeCycleDelegate,
    VehicleLinkHostApi
{

    private var source: VehicleSource?
    private let flutterApi: VehicleLinkFlutterApi?
    private var telemetryHandler: TelemetryStreamHandler?
    private var telemetryChannel: StreamTelemetryEventChannel?
    private let trackPointHandler = TrackPointStreamHandler()
    private var trackPointChannel: StreamTrackPointsEventChannel?

    init(flutterApi: VehicleLinkFlutterApi) {
        self.flutterApi = flutterApi
        super.init()
    }

    public static func register(with registrar: FlutterPluginRegistrar) {
        let messenger = registrar.messenger()
        let instance = VehicleLinkPlugin(
            flutterApi: VehicleLinkFlutterApi(binaryMessenger: messenger))
        VehicleLinkHostApiSetup.setUp(binaryMessenger: messenger, api: instance)

        let handler = TelemetryStreamHandler { [weak instance] in instance?.source
        }
        instance.telemetryHandler = handler
        instance.telemetryChannel = StreamTelemetryStreamHandler.register(
            with: messenger, streamHandler: handler)
        instance.trackPointChannel = StreamTrackPointsStreamHandler.register(
            with: messenger, streamHandler: instance.trackPointHandler)
        TripRecorder.shared.listener = instance
        // Bấm thông báo chuyến đi (UNUserNotificationCenter, AppDelegate chuyển tiếp)
        // và mở URL từ Live Activity (scene) → TripOpenRequest.
        registrar.addApplicationDelegate(instance)
        registrar.addSceneDelegate(instance)
        TripRecorder.shared.syncLiveActivity()
        // Bắt buộc: engine chỉ gọi detachFromEngine(for:) cho plugin đã publish.
        registrar.publish(instance)
    }

    // MARK: - Mở màn chuyến đi (thông báo / Live Activity)

    public func userNotificationCenter(
        _ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        // Thông báo của plugin khác: để plugin đó gọi completionHandler.
        guard TripNotifier.isTripNotification(response) else { return }
        TripOpenRequest.request()
        completionHandler()
    }

    /// App chưa chạy, mở từ Live Activity: URL nằm trong connectionOptions.
    /// Trả false: không nhận "đã xử lý kết nối" (để Flutter dựng scene bình thường).
    public func scene(
        _ scene: UIScene, willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions?
    ) -> Bool {
        if connectionOptions?.urlContexts.contains(where: { TripOpenRequest.matches($0.url) }) == true {
            TripOpenRequest.request()
        }
        return false
    }

    /// App đang chạy, bấm Live Activity.
    public func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) -> Bool {
        guard URLContexts.contains(where: { TripOpenRequest.matches($0.url) }) else { return false }
        TripOpenRequest.request()
        return true
    }

    /// Engine bị huỷ: gỡ handler để native không giữ tham chiếu tới engine cũ, ngắt nguồn dữ liệu.
    public func detachFromEngine(for registrar: FlutterPluginRegistrar) {
        VehicleLinkHostApiSetup.setUp(binaryMessenger: registrar.messenger(), api: nil)
        telemetryChannel?.setStreamHandler(nil)
        telemetryChannel = nil
        telemetryHandler?.stop()
        telemetryHandler = nil
        source?.disconnect()
        source = nil
        // KHÔNG dừng chuyến: CLLocationManager vẫn ghi vào journal.
        trackPointChannel?.setStreamHandler(nil)
        trackPointChannel = nil
        if TripRecorder.shared.listener === self { TripRecorder.shared.listener = nil }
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
        await MainActor.run {
            telemetryHandler?.start()
        }
    }

    func disconnect() throws {
        telemetryHandler?.stop()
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

    func setTelemetryPeriod(periodMs: Int64) throws {
        let ms = min(max(periodMs, 100), 2000)
        telemetryHandler?.setPeriod(TimeInterval(ms) / 1000.0)
    }

    // MARK: - Quyền vị trí

    func checkLocationPermission() throws -> LocationPermissionStatus {
        TripRecorder.shared.permissionStatus()
    }

    func requestLocationPermission(background: Bool) async throws -> LocationPermissionStatus {
        await withCheckedContinuation { cont in
            DispatchQueue.main.async {
                TripRecorder.shared.requestPermission(background: background) {
                    cont.resume(returning: $0)
                }
            }
        }
    }

    // ---------- Quyền thông báo ----------
    // iOS không cần thông báo để ghi chuyến nền (hệ thống tự hiện chỉ báo vị trí);
    // quyền này cho cảnh báo (phanh gấp, geofence). iOS chỉ hỏi được một lần.

    func checkNotificationPermission() async throws -> NotificationAccess {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        return Self.notificationAccess(settings.authorizationStatus)
    }

    func requestNotificationPermission() async throws -> NotificationAccess {
        let center = UNUserNotificationCenter.current()
        if await center.notificationSettings().authorizationStatus == .notDetermined {
            // Người dùng từ chối không phải lỗi → đọc lại trạng thái bên dưới.
            _ = try? await center.requestAuthorization(options: [.alert, .sound, .badge])
        }
        return Self.notificationAccess(await center.notificationSettings().authorizationStatus)
    }

    private static func notificationAccess(_ status: UNAuthorizationStatus) -> NotificationAccess {
        switch status {
        case .authorized, .provisional, .ephemeral: return .granted
        case .notDetermined: return .denied
        case .denied: return .deniedForever
        @unknown default: return .denied
        }
    }

    func openAppSettings() throws {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }

    // MARK: - Chuyến đi

    func startTrip(config: TripConfig) async throws -> String {
        // Hàm này chạy ngoài main: hỏi dịch vụ vị trí ở đây (gọi trên main bị Xcode cảnh báo treo UI).
        let serviceEnabled = CLLocationManager.locationServicesEnabled()
        return try await MainActor.run {
            try TripRecorder.shared.start(config: config, serviceEnabled: serviceEnabled)
        }
    }

    func resumeTrip(config: TripConfig) async throws {
        let serviceEnabled = CLLocationManager.locationServicesEnabled()
        try await MainActor.run {
            try TripRecorder.shared.resume(config: config, serviceEnabled: serviceEnabled)
        }
    }

    func stopTrip() async throws {
        await MainActor.run { TripRecorder.shared.stop() }
    }

    func currentTrip() throws -> TripStatus? {
        TripRecorder.shared.current()
    }

    /// Bấm thông báo chuyến đi / Live Activity (xem TripNotifier, TripLiveActivity).
    func consumeOpenTripRequest() throws -> Bool {
        TripOpenRequest.consume()
    }

    func readTrackPoints(tripId: String, afterSeq: Int64, limit: Int64) async throws -> [TrackPoint] {
        // Đối tượng journal riêng để đọc: chỉ lấy tới "\n" cuối nên không đọc dòng đang ghi dở.
        try await Task.detached {
            try TripJournal.forTrip(tripId).readAfter(afterSeq, limit: Int(limit))
        }.value
    }

    func listTripJournals() async throws -> [String] {
        try await Task.detached { try TripJournal.listTripIds() }.value
    }

    func deleteTripJournal(tripId: String) async throws {
        let deleted = try await MainActor.run { try TripRecorder.shared.deleteJournal(tripId: tripId) }
        if !deleted {
            throw PigeonError(code: "TRIP_ACTIVE", message: "Chuyến chưa kết thúc, không xoá journal", details: nil)
        }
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

extension VehicleLinkPlugin: TripRecorderListener {
    func tripRecorder(didRecord point: TrackPoint) {
        trackPointHandler.send(point)
    }

    func tripRecorder(statusChanged status: TripStatus?) {
        Task { @MainActor in
            do {
                try await flutterApi?.onTripStatusChanged(status: status)
            } catch is CancellationError {
            } catch {
                NSLog("VehicleLink: gửi trạng thái chuyến thất bại: \(error)")
            }
        }
    }
}
