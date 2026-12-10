import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime.utc(2026, 12, 10, 8);

  TrackPoint p(
    int seq,
    double lat,
    double lng, {
    double? mps,
    double? accuracy,
  }) => TrackPoint(
    seq: seq,
    lat: lat,
    lng: lng,
    recordedAt: t0.add(Duration(seconds: seq)),
    speedMps: mps,
    accuracyM: accuracy,
  );

  test('đường thẳng → chỉ giữ 2 đầu', () {
    // 0,0001° kinh độ ≈ 11 m, các điểm thẳng hàng.
    final points = [for (var i = 0; i < 50; i++) p(i + 1, 10, 106 + i * 1e-4)];

    final route = TrackProfile.simplify(points, 5);

    expect(route.map((e) => e.seq), [1, 50]);
  });

  test('góc rẽ lệch > ngưỡng → giữ điểm góc', () {
    final points = [
      p(1, 10, 106),
      p(2, 10, 106.0005),
      p(3, 10, 106.001), // góc
      p(4, 10.0005, 106.001),
      p(5, 10.001, 106.001),
    ];

    final route = TrackProfile.simplify(points, 5);

    expect(route.map((e) => e.seq), [1, 3, 5]);
  });

  test('bỏ điểm sai số lớn; tốc độ tối đa từ điểm tốt', () {
    final profile = TrackProfile.of([
      p(1, 10, 106, mps: 10),
      p(2, 10, 106.001, mps: 50, accuracy: 120), // sai số lớn → bỏ
      p(3, 10, 106.002, mps: 20),
    ]);

    expect(profile.originalCount, 3);
    expect(profile.route.map((e) => e.seq), [1, 3]);
    expect(profile.maxSpeedKmh, closeTo(72, 1e-9));
    expect(profile.speeds.map((s) => s.kmh), [36, 72]);
  });

  test('tốc độ thưa lại còn tối đa maxSamples (trung bình mỗi nhóm)', () {
    final points = [
      for (var i = 0; i < 1000; i++) p(i + 1, 10, 106, mps: (i % 2) * 10),
    ];

    final profile = TrackProfile.of(points, maxSamples: 100);

    expect(profile.speeds, hasLength(100));
    // Mỗi nhóm 10 điểm: 5 điểm 0 + 5 điểm 36 km/h → TB 18.
    expect(profile.speeds.first.kmh, closeTo(18, 1e-9));
    expect(profile.maxSpeedKmh, closeTo(36, 1e-9));
  });

  test('không có điểm → rỗng, không có tốc độ tối đa', () {
    final profile = TrackProfile.of(const []);
    expect(profile.route, isEmpty);
    expect(profile.speeds, isEmpty);
    expect(profile.maxSpeedKmh, isNull);
  });
}
