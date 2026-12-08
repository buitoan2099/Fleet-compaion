import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/telemetry.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_connection.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';

/// Kết nối và đọc dữ liệu xe. Mọi lỗi trả về dạng [Err] với [Failure],
/// không ném exception.
///
/// Repository **giữ** trạng thái kết nối: mọi màn cùng thấy một trạng thái.
abstract interface class VehicleRepository {
  /// Trạng thái hiện tại (đọc đồng bộ, vd làm state đầu của Cubit).
  VehicleConnection get connection;

  /// Phát **ngay** trạng thái hiện tại khi bắt đầu nghe, sau đó mọi thay đổi.
  Stream<VehicleConnection> watchConnection();

  /// Kết nối rồi lấy thông tin xe. Kết quả cũng phản ánh vào [connection].
  /// Đang `connecting` / `connected` → bỏ qua, trả `Ok`.
  Future<Result<Unit>> connect({
    VehicleSourceType source = VehicleSourceType.simulator,
    DrivingScenario scenario = DrivingScenario.city,
  });

  /// Ngắt. Gọi lúc đang `connecting` → huỷ lần kết nối đó.
  Future<Result<Unit>> disconnect();

  /// Phát telemetry **ngay** khi bắt đầu nghe, sau đó mọi thay đổi.
  /// Ngắt kết nối → stream đóng.
  Stream<Telemetry> watchTelemetry();

  Future<Result<Telemetry>> readTelemetry();

  /// Đặt chu kỳ telemetry (ms). Native kẹp vào [100, 2000]; đang tick thì đổi ngay.
  Future<Result<Unit>> setTelemetryPeriod(int periodMs);
}
