import 'package:fleet_companion/modules/trip/domain/entities/trip_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_summary.freezed.dart';

/// Một chuyến đã kết thúc, đọc từ DB trên máy (danh sách lịch sử, màn chi tiết).
@freezed
abstract class TripSummary with _$TripSummary {
  const factory TripSummary({
    required String id,
    required DateTime startedAt,
    DateTime? endedAt,

    /// Thời gian không ghi (app bị tắt rồi ghi tiếp) – không tính vào [duration].
    @Default(Duration.zero) Duration paused,

    /// Tính lúc kết thúc chuyến (bỏ điểm sai số lớn / nhảy); `0` khi chưa có.
    @Default(0) double distanceM,

    /// Khác `null` = chuyến từng bị gián đoạn rồi mới kết thúc.
    TripInterruptReason? interruptReason,

    /// Số điểm đã ghi (seq cuối).
    @Default(0) int pointCount,

    /// Server đã có đủ điểm và thông tin mới nhất.
    @Default(false) bool synced,
  }) = _TripSummary;

  const TripSummary._();

  double get distanceKm => distanceM / 1000;

  /// Thời gian đã ghi (bỏ [paused]); `null` khi chưa có giờ kết thúc.
  Duration? get duration {
    final total = endedAt?.difference(startedAt);
    if (total == null) return null;
    final active = total - paused;
    return active.isNegative ? Duration.zero : active;
  }

  /// Quãng đường / thời gian; `null` khi chưa đủ dữ liệu.
  double? get avgSpeedKmh {
    final hours = (duration?.inMilliseconds ?? 0) / 3.6e6;
    return hours > 0 ? distanceKm / hours : null;
  }
}
