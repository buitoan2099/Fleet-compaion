import 'package:fleet_companion/core/result/failure.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_info.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vehicle_connection.freezed.dart';

/// Trạng thái kết nối xe – do `VehicleRepository` giữ, các màn chỉ đọc.
///
/// freezed: union 3 trường hợp có field, cần `==` để Cubit / BlocListener so sánh.
@freezed
sealed class VehicleConnection with _$VehicleConnection {
  /// Chưa kết nối.
  /// [lost] = mất kết nối ngoài ý muốn (Bảng ĐK: "Mất kết nối", giữ số cuối mờ đi).
  /// [failure] = lần kết nối gần nhất bị lỗi (màn 03: chip "Lỗi kết nối").
  const factory VehicleConnection.disconnected({
    @Default(false) bool lost,
    Failure? failure,
  }) = VehicleDisconnected;

  const factory VehicleConnection.connecting({
    required VehicleSourceType source,
    required DrivingScenario scenario,
  }) = VehicleConnecting;

  const factory VehicleConnection.connected({
    required VehicleSourceType source,
    required DrivingScenario scenario,
    required VehicleInfo info,
  }) = VehicleConnected;
}
