import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/settings/presentation/bloc/security_state.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/settings/presentation/bloc/security_state.dart';

/// Mục "Bảo mật" trong Cài đặt: bật / tắt đăng nhập bằng sinh trắc học, đăng xuất.
@injectable
class SecurityCubit extends Cubit<SecurityState> {
  SecurityCubit(this._auth) : super(const SecurityState()) {
    _sub = _auth.watchSession().listen(_onSession);
    unawaited(_loadBiometric());
  }

  final AuthRepository _auth;
  late final StreamSubscription<AuthSession> _sub;

  Future<void> _loadBiometric() async {
    final kind = await _auth.availableBiometric();
    if (!isClosed) emit(state.copyWith(biometricKind: kind));
  }

  void _onSession(AuthSession session) {
    if (isClosed) return;
    final enabled = session is AuthSignedIn && session.biometricEnabled;
    emit(state.copyWith(biometricEnabled: enabled));
  }

  /// Bật → phải quét thành công (repository đổi phiên → [_onSession] cập nhật).
  /// [reason]: câu trên hộp thoại hệ điều hành (đã dịch).
  Future<void> setBiometric({
    required bool enabled,
    required String reason,
  }) async {
    if (state.busy) return;
    if (!enabled) {
      await _auth.disableBiometrics();
      return;
    }
    emit(state.copyWith(busy: true, failure: null));
    final result = await _auth.enableBiometrics(reason: reason);
    if (isClosed) return;
    emit(
      state.copyWith(
        busy: false,
        failure: switch (result) {
          Err(failure: CancelledFailure()) => null,
          _ => result.failureOrNull,
        },
      ),
    );
  }

  /// Router thấy phiên `signedOut` → tự chuyển về màn đăng nhập.
  Future<void> logout() => _auth.logout();

  @override
  Future<void> close() async {
    await _sub.cancel();
    await super.close();
  }
}
