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

    /// Tổng thời gian không ghi của các lần gián đoạn đã ghi tiếp.
    @Default(Duration.zero) Duration paused,
  }) = TripRecording;

  /// Dừng ghi ngoài ý muốn; journal giữ các điểm trước đó. Kết thúc bằng `stop()`.
  const factory TripStatus.interrupted({
    required String id,
    required DateTime startedAt,
    required int lastSeq,
    required TripInterruptReason reason,

    /// Không gồm lần gián đoạn hiện tại (tính từ `interruptedAt`).
    @Default(Duration.zero) Duration paused,

    /// Lúc dừng ghi (app bị kill: ước lượng theo lần cuối còn ghi được).
    DateTime? interruptedAt,
  }) = TripInterrupted;

  const TripStatus._();

  /// Mốc để đếm thời gian đã ghi: `now − elapsedFrom` = thời gian chuyến
  /// không tính lúc app bị tắt / gián đoạn.
  DateTime get elapsedFrom => startedAt.add(paused);
}
