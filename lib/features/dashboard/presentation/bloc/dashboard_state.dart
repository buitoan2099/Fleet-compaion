import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_state.freezed.dart';

/// Trạng thái màn Bảng điều khiển – suy ra từ `VehicleConnection` + telemetry.
@freezed
sealed class DashboardState with _$DashboardState {
  const factory DashboardState.disconnected() = DashboardDisconnected;

  const factory DashboardState.connecting() = DashboardConnecting;

  /// Đang đọc telemetry. [telemetry] `null` tới lần đọc đầu;
  /// [readFailure] = lỗi lần đọc gần nhất (vẫn giữ kết nối).
  const factory DashboardState.connected({
    required VehicleSourceType source,
    required VehicleInfo info,
    Telemetry? telemetry,
    Failure? readFailure,
  }) = DashboardConnected;

  /// Mất kết nối giữa chừng: giữ số cuối để UI làm mờ (spec 04).
  const factory DashboardState.lost({
    required VehicleSourceType source,
    required VehicleInfo info,
    Telemetry? telemetry,
  }) = DashboardLost;
}
