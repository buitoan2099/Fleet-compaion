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

    /// Có bước 3 (quyền thông báo) không – chỉ Android cần cho ghi chuyến.
    @Default(true) bool notificationStepEnabled,

    /// `null` = chưa đọc xong.
    NotificationAccess? notification,

    /// Đã hỏi quyền thông báo một lần trên màn này (từ chối → không hỏi lại).
    @Default(false) bool notificationAsked,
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

  /// Bước 3, sau 2 bước vị trí. Không bắt buộc: thiếu vẫn ghi được chuyến,
  /// chỉ là Android không hiện thông báo "Đang ghi".
  PermissionStepStatus get notificationStep => switch (notification) {
    NotificationAccess.granted => PermissionStepStatus.done,
    NotificationAccess.deniedForever => PermissionStepStatus.denied,
    NotificationAccess.denied when notificationAsked =>
      PermissionStepStatus.denied,
    _ when !_locationStepsDone => PermissionStepStatus.pending,
    _ => PermissionStepStatus.current,
  };

  /// Xong phần vị trí: có "luôn cho phép", hoặc đã hỏi và người dùng giữ
  /// "khi dùng app".
  bool get _locationStepsDone =>
      (permission?.canRecordInBackground ?? false) ||
      ((permission?.canRecord ?? false) && backgroundAsked);

  /// Còn hỏi được quyền thông báo trên màn này.
  bool get canAskNotification =>
      notificationStepEnabled &&
      notification == NotificationAccess.denied &&
      !notificationAsked;

  /// Không hỏi lại được nữa → chỉ còn "Mở Cài đặt".
  bool get needsSettings => whenInUseStep == PermissionStepStatus.denied;
}
