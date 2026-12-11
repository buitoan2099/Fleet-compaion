import 'package:fleet_companion/modules/trip/domain/entities/trip_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'week_stats.freezed.dart';

/// Tổng 7 ngày gần nhất (hôm nay và 6 ngày trước, theo giờ máy) cho thẻ
/// "Tuần này". Quãng đường của chuyến tính vào ngày **bắt đầu** chuyến.
@freezed
abstract class WeekStats with _$WeekStats {
  const factory WeekStats({
    /// Thứ Hai của tuần lịch chứa hôm nay (00:00 giờ máy).
    required DateTime firstDay,

    /// 7 phần tử, km mỗi ngày Thứ Hai → Chủ nhật. Ngày chưa tới = 0.
    required List<double> dayKm,

    /// Vị trí hôm nay trong [dayKm] (0 = Thứ Hai … 6 = Chủ nhật); sau nó là
    /// ngày chưa tới.
    required int todayIndex,
    @Default(0) int tripCount,
    @Default(Duration.zero) Duration drivingTime,
  }) = _WeekStats;

  /// Tuần lịch Thứ Hai → Chủ nhật chứa [now] (cột cố định T2 … CN, khớp tiêu
  /// đề "Tuần này"). [trips] ngoài tuần bị bỏ qua.
  factory WeekStats.of(List<TripSummary> trips, DateTime now) {
    final local = now.toLocal();
    final todayIndex = local.weekday - DateTime.monday;
    final first = DateTime(local.year, local.month, local.day - todayIndex);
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
      todayIndex: todayIndex,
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
