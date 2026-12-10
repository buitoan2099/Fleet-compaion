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

  test('7 ngày tính tới hôm nay; chuyến cũ hơn bị bỏ', () {
    final week = WeekStats.of([
      trip(DateTime(2026, 12, 10, 8), 12, 30), // hôm nay
      trip(DateTime(2026, 12, 10, 17), 3, 10), // hôm nay, chiều
      trip(DateTime(2026, 12, 9, 23, 50), 5, 20), // hôm qua (dù qua nửa đêm)
      trip(DateTime(2026, 12, 4), 7, 15), // ngày đầu
      trip(DateTime(2026, 12, 3, 23), 99, 60), // 7 ngày trước → ngoài
    ], now);

    expect(week.firstDay, DateTime(2026, 12, 4));
    expect(week.lastDay, DateTime(2026, 12, 10));
    expect(week.dayKm, [7, 0, 0, 0, 0, 5, 15]);
    expect(week.totalKm, 27);
    expect(week.tripCount, 4);
    expect(week.drivingTime, const Duration(minutes: 75));
  });

  test('không có chuyến → 7 số 0', () {
    final week = WeekStats.of(const [], now);
    expect(week.dayKm, List<double>.filled(7, 0));
    expect(week.tripCount, 0);
  });
}
