import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/connection_status.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/telemetry.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_info.dart';

/// Kết nối và đọc dữ liệu xe. Mọi lỗi trả về dạng [Err] với [Failure],
/// không ném exception.
abstract interface class VehicleRepository {
  Future<Result<Unit>> connect({
    VehicleSourceType source = VehicleSourceType.simulator,
    DrivingScenario scenario = DrivingScenario.city,
  });

  Future<Result<Unit>> disconnect();

  Future<Result<VehicleInfo>> getVehicleInfo();

  Future<Result<Telemetry>> readTelemetry();

  /// Native chủ động báo khi trạng thái kết nối đổi.
  Stream<ConnectionStatus> get connectionChanges;
}
