import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_state.freezed.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    /// Nguồn xe đang kết nối / đang nối; `null` = chưa kết nối.
    VehicleSourceType? vehicleSource,

    /// `null` → máy không có sinh trắc học → ẩn công tắc.
    BiometricKind? biometricKind,
    @Default(false) bool biometricEnabled,

    /// Đang hiện hộp thoại quét → khoá công tắc.
    @Default(false) bool busy,

    /// Lỗi lần bật gần nhất → toast.
    Failure? failure,
  }) = _SettingsState;
}
