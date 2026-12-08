import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/core/validation/phone_validator.dart';
import 'package:fleet_companion/features/login/bloc/login_state.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/shared/loading/loading_controller.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/login/bloc/login_state.dart';

/// Đăng nhập thành công → `AuthRepository` đổi phiên → router tự
/// chuyển trang; Cubit không điều hướng.
///
/// Cubit (không Bloc): chống bấm 2 lần bằng cờ `submitting`, không cần transformer.
/// Lúc gọi API bật loading toàn app qua [LoadingController] (`run` → luôn tắt,
/// kể cả lỗi hoặc màn đã bị gỡ).
@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._auth, this._loading) : super(_initial(_auth.session));

  final AuthRepository _auth;
  final LoadingController _loading;

  static LoginState _initial(AuthSession session) => switch (session) {
    AuthLocked(:final user, :final kind) => LoginState(
      phone: user.phone,
      lockedUser: user,
      biometricKind: kind,
    ),
    AuthSignedOut(:final reason) => LoginState(failure: reason),
    AuthSignedIn() => const LoginState(),
  };

  void phoneChanged(String value) =>
      emit(state.copyWith(phone: value.trim(), showPhoneError: false));

  void passwordChanged(String value) => emit(state.copyWith(password: value));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    if (!PhoneValidator.isValid(state.phone)) {
      emit(state.copyWith(showPhoneError: true));
      return;
    }
    emit(state.copyWith(submitting: true, failure: null));
    final result = await _loading.run(
      () => _auth.login(phone: state.phone, password: state.password),
    );
    if (isClosed) return; // thành công → router đã gỡ màn
    emit(state.copyWith(submitting: false, failure: result.failureOrNull));
  }

  /// [reason]: câu trên hộp thoại hệ điều hành (đã dịch).
  Future<void> unlockWithBiometrics(String reason) async {
    if (state.biometricKind == null || state.submitting) return;
    emit(state.copyWith(submitting: true, failure: null));
    final result = await _loading.run(
      () => _auth.unlockWithBiometrics(reason: reason),
    );
    if (isClosed) return;
    emit(
      state.copyWith(
        submitting: false,
        // Người dùng tự huỷ → không báo lỗi, chỉ ở lại màn nhập mật khẩu.
        failure: switch (result) {
          Err(failure: CancelledFailure()) => null,
          _ => result.failureOrNull,
        },
      ),
    );
  }

  /// Bỏ phiên đang khoá (và cờ sinh trắc học) để đăng nhập tài khoản khác.
  Future<void> useAnotherAccount() async {
    await _auth.logout();
    if (!isClosed) emit(const LoginState());
  }
}
