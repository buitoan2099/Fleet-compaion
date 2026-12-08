import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/settings/bloc/settings_state.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/settings/bloc/settings_state.dart';

/// Màn Cài đặt: nguồn xe đang dùng, bật / tắt đăng nhập bằng sinh trắc học,
/// đăng xuất. Theme / ngôn ngữ ở `AppCubit` (phải nằm trên `MaterialApp`).
@injectable
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._auth, VehicleRepository vehicle)
    : super(SettingsState(vehicleSource: _sourceOf(vehicle.connection))) {
    _sessionSub = _auth.watchSession().listen(_onSession);
    // Lựa chọn trên màn Kết nối xe chưa bấm "Kết nối" không được lưu →
    // chỉ phản ánh kết nối thật.
    _vehicleSub = vehicle.watchConnection().listen(_onConnection);
    unawaited(_loadBiometric());
  }

  final AuthRepository _auth;
  late final StreamSubscription<AuthSession> _sessionSub;
  late final StreamSubscription<VehicleConnection> _vehicleSub;

  static VehicleSourceType? _sourceOf(VehicleConnection connection) =>
      switch (connection) {
        VehicleConnected(:final source) => source,
        VehicleConnecting(:final source) => source,
        VehicleDisconnected() => null,
      };

  Future<void> _loadBiometric() async {
    final kind = await _auth.availableBiometric();
    if (!isClosed) emit(state.copyWith(biometricKind: kind));
  }

  void _onSession(AuthSession session) {
    if (isClosed) return;
    final enabled = session is AuthSignedIn && session.biometricEnabled;
    emit(state.copyWith(biometricEnabled: enabled));
  }

  void _onConnection(VehicleConnection connection) {
    if (isClosed) return;
    emit(state.copyWith(vehicleSource: _sourceOf(connection)));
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
    await _sessionSub.cancel();
    await _vehicleSub.cancel();
    await super.close();
  }
}
