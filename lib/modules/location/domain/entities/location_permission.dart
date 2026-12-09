import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_permission.freezed.dart';

/// Mức quyền vị trí.
enum LocationAccess {
  /// Chưa cấp (còn hỏi lại được).
  denied,

  /// Đã từ chối hẳn – chỉ còn mở Cài đặt (iOS: từ chối một lần là hết hỏi).
  deniedForever,

  /// Chỉ khi đang dùng app.
  whenInUse,

  /// Luôn cho phép – cần để chuyến đi sống lại sau khi app bị tắt.
  always,
}

/// freezed: Cubit màn xin quyền so sánh trạng thái cũ / mới bằng `==`.
@freezed
abstract class LocationPermission with _$LocationPermission {
  const factory LocationPermission({
    required LocationAccess access,

    /// false: Android chỉ cấp vị trí gần đúng, iOS tắt "Vị trí chính xác".
    required bool precise,

    /// GPS / dịch vụ vị trí của máy đang bật.
    required bool serviceEnabled,
  }) = _LocationPermission;

  const LocationPermission._();

  /// Đủ để bắt đầu ghi chuyến (khi app đang mở).
  bool get canRecord =>
      access == LocationAccess.whenInUse || access == LocationAccess.always;

  /// Đủ để chuyến ghi tiếp sau khi app bị hệ thống tắt.
  bool get canRecordInBackground => access == LocationAccess.always;
}
