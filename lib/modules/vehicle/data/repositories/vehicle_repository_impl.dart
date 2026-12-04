import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/data/mappers/vehicle_link_mappers.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/connection_status.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/telemetry.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_info.dart';
import 'package:fleet_companion/modules/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Cài đặt [VehicleRepository] bằng plugin `vehicle_link`.
///
/// `guardNative` đổi `PlatformException` (NOT_CONNECTED, NOT_SUPPORTED…) sang
/// [Failure]; lớp trên chỉ thấy [Result].
@LazySingleton(as: VehicleRepository)
class VehicleRepositoryImpl implements VehicleRepository {
  VehicleRepositoryImpl(this._client);

  final link.VehicleLinkClient _client;

  @override
  Future<Result<Unit>> connect({
    VehicleSourceType source = VehicleSourceType.simulator,
    DrivingScenario scenario = DrivingScenario.city,
  }) => guardNative(() async {
    await _client.connect(source: source.toLink(), scenario: scenario.toLink());
    return unit;
  });

  @override
  Future<Result<Unit>> disconnect() => guardNative(() async {
    await _client.disconnect();
    return unit;
  });

  @override
  Future<Result<VehicleInfo>> getVehicleInfo() =>
      guardNative(() async => (await _client.getVehicleInfo()).toEntity());

  @override
  Future<Result<Telemetry>> readTelemetry() =>
      guardNative(() async => (await _client.readTelemetry()).toEntity());

  @override
  Stream<ConnectionStatus> get connectionChanges =>
      _client.connectionChanges.map((e) => e.toEntity());
}
