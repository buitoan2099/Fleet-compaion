import 'dart:async';

import 'package:vehicle_link/src/vehicle_link_api.g.dart';

class ConnectionEvent {
  const ConnectionEvent({required this.connected, required this.reason});

  final bool connected;
  final String? reason;
}

class VehicleLinkClient implements VehicleLinkFlutterApi {
  /// broadcast: cho phép nhiều nơi cùng lắng nghe (Dashboard, Cubit khác...).
  final _connection = StreamController<ConnectionEvent>.broadcast();
  final VehicleLinkHostApi _hostApi;
  final Stream<TelemetrySnapshot> Function() _openTelemetry;

  VehicleLinkClient({
    VehicleLinkHostApi? hostApi,
    Stream<TelemetrySnapshot> Function()? openTelemetry,
  }) : _hostApi = hostApi ?? VehicleLinkHostApi(),
       _openTelemetry = openTelemetry ?? streamTelemetry {
    VehicleLinkFlutterApi.setUp(this);
  }

  /// Số liệu xe ~5 Hz do native đẩy lên (broadcast). Người nghe đầu tiên →
  /// native `onListen` bắt đầu tick; người cuối huỷ → `onCancel` dừng.
  ///
  /// `late final`: Pigeon tạo EventChannel mới mỗi lần gọi `streamTelemetry()`
  /// → chỉ gọi một lần, mọi nơi dùng chung stream này.
  late final Stream<TelemetrySnapshot> telemetry = _openTelemetry();

  Future<void> connect({
    SourceType source = SourceType.simulator,
    DrivingScenario scenario = DrivingScenario.city,
  }) async {
    return _hostApi.connect(source, scenario);
  }

  Future<void> disconnect() => _hostApi.disconnect();

  Future<bool> isConnected() => _hostApi.isConnected();

  Future<VehicleInfo> getVehicleInfo() => _hostApi.getVehicleInfo();

  Future<TelemetrySnapshot> readTelemetry() => _hostApi.readTelemetry();

  Future<void> setTelemetryPeriod(int periodMs) =>
      _hostApi.setTelemetryPeriod(periodMs);

  /// Sự kiện kết nối do native gọi ngược lên (FlutterApi).
  Stream<ConnectionEvent> get connectionChanges => _connection.stream;

  @override
  void onConnectionChanged(bool connected, String? reason) {
    return _connection.add(
      ConnectionEvent(connected: connected, reason: reason),
    );
  }

  void dispose() {
    VehicleLinkFlutterApi.setUp(null);
    unawaited(_connection.close());
  }
}
