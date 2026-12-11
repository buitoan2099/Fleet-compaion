import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 11, 8);

  TripSummary trip({Duration paused = Duration.zero}) => TripSummary(
    id: 't1',
    startedAt: t0,
    endedAt: t0.add(const Duration(hours: 1)),
    distanceM: 30000,
    paused: paused,
  );

  test('thời lượng trừ thời gian dừng; tốc độ TB theo thời gian đã ghi', () {
    final t = trip(paused: const Duration(minutes: 30));
    expect(t.duration, const Duration(minutes: 30));
    expect(t.avgSpeedKmh, 60);
  });

  test('paused lớn hơn tổng (lệch đồng hồ) → 0, không âm', () {
    final t = trip(paused: const Duration(hours: 2));
    expect(t.duration, Duration.zero);
    expect(t.avgSpeedKmh, isNull);
  });
}
