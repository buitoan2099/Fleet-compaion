import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_status.freezed.dart';

/// Vì sao chuyến dừng ghi ngoài ý muốn.
enum TripInterruptReason {
  /// Quyền vị trí bị thu hồi.
  permission,

  /// Android: process bị tắt và service không chạy lại được.
  killed,

  /// iOS: app bị vuốt tắt / hệ thống tắt.
  terminated,

  /// Không ghi được (đầy bộ nhớ, không chạy được service).
  error,

  /// Native trả lý do mới mà app chưa biết.
  unknown,
}

/// Chuyến native đang giữ. `null` (ở repository) = không có chuyến.
///
/// freezed: union có field, Cubit so sánh bằng `==`.
@freezed
sealed class TripStatus with _$TripStatus {
  const factory TripStatus.recording({
    required String id,
    required DateTime startedAt,

    /// seq của điểm cuối đã ghi (0 = chưa có điểm).
    required int lastSeq,
  }) = TripRecording;

  /// Dừng ghi ngoài ý muốn; journal giữ các điểm trước đó. Kết thúc bằng `stop()`.
  const factory TripStatus.interrupted({
    required String id,
    required DateTime startedAt,
    required int lastSeq,
    required TripInterruptReason reason,
  }) = TripInterrupted;
}
