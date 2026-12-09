import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_permission_state.freezed.dart';

/// Trạng thái hiển thị của một bước xin quyền.
enum PermissionStepStatus { done, current, pending, denied }

@freezed
abstract class LocationPermissionState with _$LocationPermissionState {
  const factory LocationPermissionState({
    /// `null` = chưa đọc xong lần đầu.
    LocationPermission? permission,

    /// Đã xin "Luôn cho phép" một lần (người dùng có thể chọn "Giữ khi dùng app").
    @Default(false) bool backgroundAsked,
    Failure? failure,
  }) = _LocationPermissionState;

  const LocationPermissionState._();

  PermissionStepStatus get whenInUseStep => switch (permission) {
    LocationPermission(canRecord: true) => PermissionStepStatus.done,
    LocationPermission(access: LocationAccess.deniedForever) =>
      PermissionStepStatus.denied,
    _ => PermissionStepStatus.current,
  };

  PermissionStepStatus get alwaysStep => switch (permission) {
    LocationPermission(canRecordInBackground: true) =>
      PermissionStepStatus.done,
    LocationPermission(canRecord: true) when backgroundAsked =>
      PermissionStepStatus.denied,
    LocationPermission(canRecord: true) => PermissionStepStatus.current,
    _ => PermissionStepStatus.pending,
  };

  /// Không hỏi lại được nữa → chỉ còn "Mở Cài đặt".
  bool get needsSettings => whenInUseStep == PermissionStepStatus.denied;
}
