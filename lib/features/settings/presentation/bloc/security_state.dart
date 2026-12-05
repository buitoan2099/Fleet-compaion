import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_state.freezed.dart';

@freezed
abstract class SecurityState with _$SecurityState {
  const factory SecurityState({
    /// `null` → máy không có sinh trắc học → ẩn công tắc.
    BiometricKind? biometricKind,
    @Default(false) bool biometricEnabled,

    /// Đang hiện hộp thoại quét → khoá công tắc.
    @Default(false) bool busy,

    /// Lỗi lần bật gần nhất → snackbar.
    Failure? failure,
  }) = _SecurityState;
}
