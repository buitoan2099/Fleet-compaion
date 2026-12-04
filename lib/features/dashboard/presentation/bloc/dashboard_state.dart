import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_state.freezed.dart';

/// Trạng thái màn Bảng điều khiển.
///
/// Dùng freezed (theo rule "freezed hay viết tay"): union 3 trường hợp,
/// `connected` cần `copyWith` đặt `readFailure` về `null`.
/// `sealed` → UI `switch` phải xử lý đủ 3 trường hợp.
/// [scenario] có ở mọi trường hợp → đọc thẳng `state.scenario`.
@freezed
sealed class DashboardState with _$DashboardState {
  /// Chưa kết nối. [failure] khác null = lần kết nối / đọc trước bị lỗi.
  const factory DashboardState.disconnected({
    required DrivingScenario scenario,
    Failure? failure,
  }) = DashboardDisconnected;

  /// Đang gọi `connect` + `getVehicleInfo`.
  const factory DashboardState.connecting({required DrivingScenario scenario}) =
      DashboardConnecting;

  /// Đã kết nối, đang đọc telemetry định kỳ.
  /// [telemetry] `null` cho tới lần đọc đầu; [readFailure] = lỗi lần đọc gần nhất
  /// (vẫn giữ kết nối, đọc được lại → `null`).
  const factory DashboardState.connected({
    required DrivingScenario scenario,
    required VehicleInfo info,
    Telemetry? telemetry,
    Failure? readFailure,
  }) = DashboardConnected;
}
