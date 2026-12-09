import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_test/flutter_test.dart';

final _t0 = DateTime.utc(2026, 12, 9, 8);

/// Điểm cách nhau ~111 m theo vĩ độ (0.001°), mỗi điểm cách 10 s.
TrackPoint _p(int i, {double? accuracy, double? lat, double? speedMps}) =>
    TrackPoint(
      seq: i + 1,
      lat: lat ?? 10 + i * 0.001,
      lng: 106,
      recordedAt: _t0.add(Duration(seconds: i * 10)),
      accuracyM: accuracy,
      speedMps: speedMps,
    );

void main() {
  test('rỗng → 0, không có tốc độ', () {
    expect(TrackMetrics.of(const []), const TrackMetrics());
  });

  test('cộng quãng đường giữa các điểm liên tiếp (haversine)', () {
    final m = TrackMetrics.of([for (var i = 0; i < 4; i++) _p(i)]);
    expect(m.distanceM, closeTo(333.6, 1));
    expect(m.distanceKm, closeTo(0.3336, 0.001));
  });

  test('bỏ điểm sai số > 50 m', () {
    final m = TrackMetrics.of([_p(0), _p(1, accuracy: 80), _p(2)]);
    // Bỏ điểm giữa: vẫn tính đoạn 0 → 2 (~222 m).
    expect(m.distanceM, closeTo(222.4, 1));
  });

  test('bỏ điểm "nhảy" (vận tốc suy ra > 250 km/h)', () {
    final m = TrackMetrics.of([_p(0), _p(1, lat: 10.5), _p(2)]);
    // 10.5° trong 10 s ≈ 20.000 km/h → bỏ; còn 0 → 2.
    expect(m.distanceM, closeTo(222.4, 1));
  });

  test('tốc độ hiện tại = speed GPS điểm cuối, đổi m/s → km/h', () {
    final m = TrackMetrics.of([_p(0), _p(1, speedMps: 10)]);
    expect(m.currentSpeedKmh, closeTo(36, 0.001));
  });

  test('tốc độ TB = quãng đường / thời gian từ startedAt', () {
    // 333,6 m trong 30 s từ điểm đầu, startedAt sớm hơn 30 s → 60 s.
    final m = TrackMetrics.of([
      for (var i = 0; i < 4; i++) _p(i),
    ], startedAt: _t0.subtract(const Duration(seconds: 30)));
    expect(m.avgSpeedKmh, closeTo(333.6 / 60 * 3.6, 0.1));
  });
}
