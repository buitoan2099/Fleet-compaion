import 'package:fleet_companion/core/result/failure.dart';
import 'package:fleet_companion/modules/auth/domain/entities/auth_user.dart';
import 'package:fleet_companion/modules/auth/domain/entities/biometric_kind.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session.freezed.dart';

/// Phiên đăng nhập – do `AuthRepository` giữ; router và các màn chỉ đọc.
@freezed
sealed class AuthSession with _$AuthSession {
  /// Chưa đăng nhập. [reason] khác null khi bị đăng xuất ngoài ý muốn
  /// (refresh token hết hạn / bị thu hồi) → màn đăng nhập báo cho người dùng.
  const factory AuthSession.signedOut({Failure? reason}) = AuthSignedOut;

  /// Còn phiên trên máy nhưng đã bật đăng nhập bằng sinh trắc học → phải quét
  /// (hoặc nhập mật khẩu) mới vào app.
  const factory AuthSession.locked({
    required AuthUser user,
    required BiometricKind kind,
  }) = AuthLocked;

  const factory AuthSession.signedIn({
    required AuthUser user,
    @Default(false) bool biometricEnabled,
  }) = AuthSignedIn;
}
