import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/onboarding/bloc/location_permission_state.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/onboarding/bloc/location_permission_state.dart';

/// Màn 02: xin quyền vị trí theo 2 bước (khi dùng app → luôn cho phép), rồi
/// quyền thông báo (bước 3, không bắt buộc). Mỗi lần bấm "Tiếp tục" chỉ hiện
/// một hộp thoại hệ thống.
@injectable
class LocationPermissionCubit extends Cubit<LocationPermissionState> {
  LocationPermissionCubit(
    this._repository,
    NotificationPermissionRepository notifications,
  ) : _notifications = notifications,
      super(
        LocationPermissionState(
          notificationStepEnabled: notifications.neededForTripRecording,
        ),
      );

  final LocationRepository _repository;
  final NotificationPermissionRepository _notifications;

  /// Lần xin quyền gần nhất trả `deniedForever` (hộp thoại đã bị chặn).
  ///
  /// Android chỉ biết "bị chặn" ngay sau khi hỏi; đọc trạng thái thì chỉ ra
  /// `denied`. Hộp thoại đóng làm app resume → [check] chạy lại → không được để
  /// nó xoá kết luận này. Xoá khi người dùng mở Cài đặt (có thể đã đổi quyền).
  bool _blocked = false;

  /// Đọc lại quyền – lần đầu và khi quay lại từ Cài đặt / hộp thoại.
  Future<void> check() async {
    final notification = state.notificationStepEnabled
        ? (await _notifications.check()).valueOrNull
        : null;
    if (!isClosed && notification != null) {
      emit(state.copyWith(notification: notification));
    }
    final result = await _repository.check();
    if (result case Ok(value: final p)
        when _blocked && p.access == LocationAccess.denied) {
      _apply(Ok(p.copyWith(access: LocationAccess.deniedForever)));
      return;
    }
    _apply(result);
  }

  /// "Tiếp tục": xin quyền của bước hiện tại. Trả `true` khi xong: phần vị trí
  /// xong ("luôn cho phép", hoặc đã từ chối bước 2 – vẫn ghi được khi mở app)
  /// và không còn hỏi được quyền thông báo (đã có / đã hỏi / bị chặn).
  Future<bool> next() async {
    final permission = state.permission;
    if (permission == null) {
      await check();
      return false;
    }
    if (!permission.canRecord) {
      if (state.needsSettings) return false;
      final result = await _repository.request(background: false);
      if (result case Ok(:final value)) {
        _blocked = value.access == LocationAccess.deniedForever;
      }
      _apply(result);
      return false;
    }
    if (permission.canRecordInBackground || state.backgroundAsked) {
      return await _askNotification();
    }
    final result = await _repository.request(background: true);
    if (isClosed) return false;
    emit(state.copyWith(backgroundAsked: true));
    _apply(result);
    // Còn bước thông báo → ở lại để người dùng thấy bước 3 rồi bấm tiếp.
    return (state.permission?.canRecordInBackground ?? false) &&
        !state.canAskNotification;
  }

  /// Bước 3. Từ chối không chặn việc ghi chuyến → luôn trả `true`.
  Future<bool> _askNotification() async {
    if (!state.canAskNotification) return true;
    final result = await _notifications.request();
    if (isClosed) return false;
    emit(
      state.copyWith(
        notificationAsked: true,
        notification: result.valueOrNull ?? state.notification,
      ),
    );
    return true;
  }

  Future<void> openSettings() async {
    _blocked = false;
    await _repository.openAppSettings();
  }

  void _apply(Result<LocationPermission> result) {
    if (isClosed) return;
    switch (result) {
      case Ok(:final value):
        emit(state.copyWith(permission: value, failure: null));
      case Err(:final failure):
        emit(state.copyWith(failure: failure));
    }
  }
}
