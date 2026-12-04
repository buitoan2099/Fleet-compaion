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

  VehicleLinkClient({VehicleLinkHostApi? hostApi})
    : _hostApi = hostApi ?? VehicleLinkHostApi() {
    VehicleLinkFlutterApi.setUp(this);
  }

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
