import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Giờ máy (local): thẻ tuần chia ngày theo giờ người dùng thấy.
  final now = DateTime(2026, 12, 10, 15);

  TripSummary trip(DateTime start, double km, int minutes) => TripSummary(
    id: '$start',
    startedAt: start.toUtc(),
    endedAt: start.add(Duration(minutes: minutes)).toUtc(),
    distanceM: km * 1000,
  );

  test('tuần lịch T2 → CN chứa hôm nay; ngoài tuần bị bỏ', () {
    // 10/12/2026 là thứ Năm → tuần 07/12 (T2) – 13/12 (CN).
    final week = WeekStats.of([
      trip(DateTime(2026, 12, 10, 8), 12, 30), // hôm nay (T5)
      trip(DateTime(2026, 12, 10, 17), 3, 10), // hôm nay, chiều
      trip(DateTime(2026, 12, 9, 23, 50), 5, 20), // T4 (dù qua nửa đêm)
      trip(DateTime(2026, 12, 7), 7, 15), // T2
      trip(DateTime(2026, 12, 6, 23), 99, 60), // CN tuần trước → ngoài
    ], now);

    expect(week.firstDay, DateTime(2026, 12, 7));
    expect(week.lastDay, DateTime(2026, 12, 13));
    expect(week.todayIndex, 3);
    expect(week.dayKm, [7, 0, 5, 15, 0, 0, 0]);
    expect(week.totalKm, 27);
    expect(week.tripCount, 4);
    expect(week.drivingTime, const Duration(minutes: 75));
  });

  test('thứ Hai → hôm nay ở cột đầu; Chủ nhật → cột cuối', () {
    expect(WeekStats.of(const [], DateTime(2026, 12, 7, 9)).todayIndex, 0);
    final sunday = WeekStats.of(const [], DateTime(2026, 12, 13, 23));
    expect(sunday.todayIndex, 6);
    expect(sunday.firstDay, DateTime(2026, 12, 7));
  });

  test('không có chuyến → 7 số 0', () {
    final week = WeekStats.of(const [], now);
    expect(week.dayKm, List<double>.filled(7, 0));
    expect(week.tripCount, 0);
  });
}
