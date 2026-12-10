import 'package:fleet_companion/modules/trip/domain/entities/trip_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'week_stats.freezed.dart';

/// Tổng 7 ngày gần nhất (hôm nay và 6 ngày trước, theo giờ máy) cho thẻ
/// "Tuần này". Quãng đường của chuyến tính vào ngày **bắt đầu** chuyến.
@freezed
abstract class WeekStats with _$WeekStats {
  const factory WeekStats({
    /// Ngày đầu (00:00 giờ máy); ngày cuối = hôm nay.
    required DateTime firstDay,

    /// 7 phần tử, km mỗi ngày, cũ trước – phần tử cuối là hôm nay.
    required List<double> dayKm,
    @Default(0) int tripCount,
    @Default(Duration.zero) Duration drivingTime,
  }) = _WeekStats;

  /// [trips] có thể gồm chuyến ngoài 7 ngày – bị bỏ qua.
  factory WeekStats.of(List<TripSummary> trips, DateTime now) {
    final local = now.toLocal();
    final today = DateTime(local.year, local.month, local.day);
    final first = DateTime(today.year, today.month, today.day - (days - 1));
    final km = List<double>.filled(days, 0);
    var count = 0;
    var driving = Duration.zero;
    for (final t in trips) {
      final start = t.startedAt.toLocal();
      final day = DateTime(start.year, start.month, start.day);
      // Đếm theo ngày lịch (không chia giờ) → đúng cả ngày đổi giờ mùa hè.
      final index = _daysBetween(first, day);
      if (index < 0 || index >= days) continue;
      km[index] += t.distanceKm;
      count++;
      driving += t.duration ?? Duration.zero;
    }
    return WeekStats(
      firstDay: first,
      dayKm: km,
      tripCount: count,
      drivingTime: driving,
    );
  }

  const WeekStats._();

  static const days = 7;

  double get totalKm => dayKm.fold(0, (a, b) => a + b);

  DateTime get lastDay =>
      DateTime(firstDay.year, firstDay.month, firstDay.day + days - 1);

  static int _daysBetween(DateTime a, DateTime b) => DateTime.utc(
    b.year,
    b.month,
    b.day,
  ).difference(DateTime.utc(a.year, a.month, a.day)).inDays;
}
