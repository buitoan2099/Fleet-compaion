import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/auth/data/datasources/auth_api.dart';
import 'package:fleet_companion/modules/auth/data/datasources/biometric_auth.dart';
import 'package:fleet_companion/modules/auth/data/datasources/token_refresher.dart';
import 'package:fleet_companion/modules/auth/data/datasources/token_storage.dart';
import 'package:fleet_companion/modules/auth/domain/entities/auth_session.dart';
import 'package:fleet_companion/modules/auth/domain/entities/biometric_kind.dart';
import 'package:fleet_companion/modules/auth/domain/repositories/auth_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';

/// Giữ phiên đăng nhập cho cả app.
///
/// Quy tắc sinh trắc học:
/// - Chỉ bật được khi đã đăng nhập, và phải quét thành công.
/// - Đã bật → mỗi lần mở app phiên ở trạng thái `locked`, quét mới vào.
/// - Đăng xuất (hoặc phiên hết hạn) → tắt; đăng nhập lại phải bật lại.
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._api,
    this._storage,
    this._biometric,
    this._refresher,
  ) {
    _expiredSub = _refresher.sessionExpired.listen((_) => unawaited(_expire()));
  }

  final AuthApi _api;
  final TokenStorage _storage;
  final BiometricAuth _biometric;
  final TokenRefresher _refresher;
  late final StreamSubscription<void> _expiredSub;
  final _changes = StreamController<AuthSession>.broadcast();

  AuthSession _state = const AuthSession.signedOut();

  @override
  AuthSession get session => _state;

  @override
  Stream<AuthSession> watchSession() => Stream.multi((controller) {
    controller.add(_state);
    final sub = _changes.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = sub.cancel;
  });

  @override
  Future<Result<Unit>> restore() => guardStorage(() async {
    await _storage.load();
    final user = await _storage.readUser();
    if (_storage.refreshToken == null || user == null) {
      _emit(const AuthSession.signedOut());
      return unit;
    }
    if (!await _storage.readBiometricEnabled()) {
      // Không bật sinh trắc học → vào thẳng app (như app thật: không bắt đăng
      // nhập lại mỗi lần mở). Access token hết hạn thì interceptor tự refresh.
      _emit(AuthSession.signedIn(user: user));
      return unit;
    }
    final kind = await _biometric.availableKind();
    if (kind == null) {
      // Đã bật nhưng máy không còn sinh trắc học (xoá vân tay, tắt Face ID)
      // → không mở khoá được → bắt đăng nhập lại bằng mật khẩu.
      await logout();
      return unit;
    }
    _emit(AuthSession.locked(user: user, kind: kind));
    return unit;
  });

  @override
  Future<Result<Unit>> login({
    required String phone,
    required String password,
  }) async {
    final previous = _state;
    final oldRefresh = _storage.refreshToken;
    final result = await guardApi(
      () => _api.login(phone: phone, password: password),
    );
    switch (result) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: final tokens):
        final user = tokens.user.toEntity();
        // Đang khoá bằng sinh trắc học mà nhập mật khẩu của chính tài khoản đó
        // → giữ cờ. Tài khoản khác → không có cờ.
        final keepBiometric =
            previous is AuthLocked && previous.user.phone == user.phone;
        final saved = await guardStorage(() async {
          await _storage.saveTokens(
            access: tokens.accessToken,
            refresh: tokens.refreshToken,
          );
          await _storage.saveUser(user);
          await _storage.setBiometricEnabled(enabled: keepBiometric);
        });
        if (saved case Err(:final failure)) {
          // Lưu dở → dọn để lần mở sau không vào bằng phiên nửa vời.
          await _storage.clear();
          unawaited(_revoke(tokens.refreshToken));
          return Err(failure);
        }
        if (oldRefresh != null) unawaited(_revoke(oldRefresh));
        _emit(
          AuthSession.signedIn(user: user, biometricEnabled: keepBiometric),
        );
        return const Ok(unit);
    }
  }

  @override
  Future<Result<Unit>> unlockWithBiometrics({required String reason}) async {
    final locked = _state;
    if (locked is! AuthLocked) return const Err(CancelledFailure());
    final result = await _biometric.authenticate(reason);
    // Có thể đã đăng xuất / đăng nhập bằng mật khẩu trong lúc hộp thoại mở.
    if (result is Ok<Unit> && _state == locked) {
      _emit(AuthSession.signedIn(user: locked.user, biometricEnabled: true));
    }
    return result;
  }

  @override
  Future<BiometricKind?> availableBiometric() => _biometric.availableKind();

  @override
  Future<Result<Unit>> enableBiometrics({required String reason}) async {
    if (_state is! AuthSignedIn) return const Err(CancelledFailure());
    if (await _biometric.availableKind() == null) {
      return const Err(BiometricFailure(BiometricFailureReason.unavailable));
    }
    final result = await _biometric.authenticate(reason);
    final current = _state;
    if (result is Ok<Unit> && current is AuthSignedIn) {
      await _storage.setBiometricEnabled(enabled: true);
      _emit(current.copyWith(biometricEnabled: true));
    }
    return result;
  }

  @override
  Future<void> disableBiometrics() async {
    await _storage.setBiometricEnabled(enabled: false);
    final current = _state;
    if (current is AuthSignedIn) {
      _emit(current.copyWith(biometricEnabled: false));
    }
  }

  @override
  Future<void> logout() async {
    final refresh = _storage.refreshToken;
    // Xoá trên máy trước → đăng xuất được cả khi mất mạng; báo server sau.
    await _storage.clear();
    _emit(const AuthSession.signedOut());
    if (refresh != null) unawaited(_revoke(refresh));
  }

  Future<void> _expire() async {
    await _storage.clear();
    _emit(const AuthSession.signedOut(reason: UnauthorizedFailure()));
  }

  /// Báo server thu hồi refresh token. Lỗi mạng bỏ qua: token tự hết hạn.
  Future<void> _revoke(String refreshToken) async {
    await guardApi(() => _api.logout(refreshToken));
  }

  void _emit(AuthSession next) {
    if (next == _state) return;
    _state = next;
    _changes.add(next);
  }

  /// Singleton sống cả app; test gọi để dọn. Không dùng `@disposeMethod` vì
  /// đăng ký `as: AuthRepository` (interface không có `dispose`).
  Future<void> dispose() async {
    await _expiredSub.cancel();
    await _changes.close();
  }
}
