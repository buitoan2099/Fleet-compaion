import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/onboarding/bloc/location_permission_state.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/onboarding/bloc/location_permission_state.dart';

/// Màn 02: xin quyền vị trí theo 2 bước (khi dùng app → luôn cho phép).
@injectable
class LocationPermissionCubit extends Cubit<LocationPermissionState> {
  LocationPermissionCubit(this._repository)
    : super(const LocationPermissionState());

  final LocationRepository _repository;

  /// Lần xin quyền gần nhất trả `deniedForever` (hộp thoại đã bị chặn).
  ///
  /// Android chỉ biết "bị chặn" ngay sau khi hỏi; đọc trạng thái thì chỉ ra
  /// `denied`. Hộp thoại đóng làm app resume → [check] chạy lại → không được để
  /// nó xoá kết luận này. Xoá khi người dùng mở Cài đặt (có thể đã đổi quyền).
  bool _blocked = false;

  /// Đọc lại quyền – lần đầu và khi quay lại từ Cài đặt / hộp thoại.
  Future<void> check() async {
    final result = await _repository.check();
    if (result case Ok(value: final p)
        when _blocked && p.access == LocationAccess.denied) {
      _apply(Ok(p.copyWith(access: LocationAccess.deniedForever)));
      return;
    }
    _apply(result);
  }

  /// "Tiếp tục": xin quyền của bước hiện tại. Trả `true` khi xong (đã có
  /// "luôn cho phép", hoặc người dùng đã từ chối bước 2 – vẫn ghi được khi mở app).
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
    if (permission.canRecordInBackground || state.backgroundAsked) return true;
    final result = await _repository.request(background: true);
    if (isClosed) return false;
    emit(state.copyWith(backgroundAsked: true));
    _apply(result);
    return state.permission?.canRecordInBackground ?? false;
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
