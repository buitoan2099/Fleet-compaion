import 'dart:math' as math;

import 'package:fleet_companion/modules/trip/domain/entities/track_metrics.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'track_profile.freezed.dart';

/// Một mốc trên biểu đồ tốc độ.
@freezed
abstract class SpeedSample with _$SpeedSample {
  const factory SpeedSample({required DateTime at, required double kmh}) =
      _SpeedSample;
}

/// Dữ liệu vẽ màn chi tiết chuyến từ điểm thô: lộ trình rút gọn cho bản đồ,
/// chuỗi tốc độ thưa cho biểu đồ, tốc độ tối đa.
///
/// Chuyến 1 giờ ~3.600 điểm: vẽ hết thì bản đồ / biểu đồ nặng mà mắt không
/// thấy khác → rút gọn. Hàm thuần, chạy được trong isolate.
@freezed
abstract class TrackProfile with _$TrackProfile {
  const factory TrackProfile({
    required List<TrackPoint> route,
    required List<SpeedSample> speeds,

    /// Số điểm trước khi rút gọn (gồm cả điểm bị bỏ vì sai số).
    required int originalCount,

    /// Lớn nhất trong các điểm có tốc độ GPS; `null` khi không có điểm nào.
    double? maxSpeedKmh,
  }) = _TrackProfile;

  factory TrackProfile.of(
    List<TrackPoint> points, {
    double toleranceM = defaultToleranceM,
    int maxSamples = defaultMaxSamples,
  }) {
    final good = [
      for (final p in points)
        if ((p.accuracyM ?? 0) <= TrackMetrics.maxAccuracyM) p,
    ];
    double? max;
    final raw = <SpeedSample>[];
    for (final p in good) {
      final mps = p.speedMps;
      if (mps == null || mps < 0) continue;
      final kmh = mps * 3.6;
      raw.add(SpeedSample(at: p.recordedAt, kmh: kmh));
      if (max == null || kmh > max) max = kmh;
    }
    return TrackProfile(
      route: simplify(good, toleranceM),
      speeds: _downsample(raw, maxSamples),
      originalCount: points.length,
      maxSpeedKmh: max,
    );
  }

  /// Sai lệch tối đa của đường rút gọn so với đường thật – nhỏ hơn nét vẽ.
  static const defaultToleranceM = 5.0;

  /// Đủ mượt cho biểu đồ rộng ~360 px.
  static const defaultMaxSamples = 120;

  /// Douglas–Peucker (vòng lặp + stack, không đệ quy → không tràn stack với
  /// chuyến dài). Giữ điểm đầu, cuối và điểm lệch > [toleranceM] mét.
  static List<TrackPoint> simplify(List<TrackPoint> points, double toleranceM) {
    if (points.length <= 2) return List.of(points);
    final keep = List<bool>.filled(points.length, false);
    keep[0] = true;
    keep[points.length - 1] = true;
    final stack = <(int, int)>[(0, points.length - 1)];
    while (stack.isNotEmpty) {
      final (from, to) = stack.removeLast();
      var maxD = 0.0;
      var index = -1;
      for (var i = from + 1; i < to; i++) {
        final d = _distanceToSegmentM(points[i], points[from], points[to]);
        if (d > maxD) {
          maxD = d;
          index = i;
        }
      }
      if (index != -1 && maxD > toleranceM) {
        keep[index] = true;
        stack
          ..add((from, index))
          ..add((index, to));
      }
    }
    return [
      for (var i = 0; i < points.length; i++)
        if (keep[i]) points[i],
    ];
  }

  /// Chia đều theo thứ tự thành [max] nhóm, lấy trung bình mỗi nhóm.
  static List<SpeedSample> _downsample(List<SpeedSample> samples, int max) {
    if (samples.length <= max) return samples;
    final out = <SpeedSample>[];
    for (var b = 0; b < max; b++) {
      final from = b * samples.length ~/ max;
      final to = (b + 1) * samples.length ~/ max;
      var sum = 0.0;
      for (var i = from; i < to; i++) {
        sum += samples[i].kmh;
      }
      out.add(
        SpeedSample(at: samples[(from + to) ~/ 2].at, kmh: sum / (to - from)),
      );
    }
    return out;
  }
}

/// Khoảng cách (m) từ [p] tới đoạn [a]–[b]. Chiếu phẳng quanh [a]
/// (equirectangular) – sai số không đáng kể ở cự ly một chuyến xe.
double _distanceToSegmentM(TrackPoint p, TrackPoint a, TrackPoint b) {
  const earthRadiusM = 6371000.0;
  final cosLat = math.cos(a.lat * math.pi / 180);
  (double, double) xy(TrackPoint q) => (
    (q.lng - a.lng) * math.pi / 180 * earthRadiusM * cosLat,
    (q.lat - a.lat) * math.pi / 180 * earthRadiusM,
  );
  final (px, py) = xy(p);
  final (bx, by) = xy(b);
  final len2 = bx * bx + by * by;
  if (len2 == 0) return math.sqrt(px * px + py * py);
  final t = ((px * bx + py * by) / len2).clamp(0.0, 1.0);
  final dx = px - t * bx;
  final dy = py - t * by;
  return math.sqrt(dx * dx + dy * dy);
}
