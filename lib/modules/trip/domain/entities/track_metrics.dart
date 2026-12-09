import 'dart:math' as math;

import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'track_metrics.freezed.dart';

/// Số liệu tính từ lộ trình: quãng đường, tốc độ hiện tại, tốc độ trung bình.
///
/// Journal giữ điểm thô; điểm xấu chỉ bị bỏ ở đây (đổi ngưỡng không cần sửa native):
/// sai số > [maxAccuracyM], hoặc "nhảy" (vận tốc suy ra > [maxJumpKmh]).
@freezed
abstract class TrackMetrics with _$TrackMetrics {
  const factory TrackMetrics({
    @Default(0) double distanceM,

    /// Tốc độ GPS của điểm cuối; `null` khi máy không có giá trị.
    double? currentSpeedKmh,

    /// Quãng đường / thời gian từ lúc bắt đầu; `null` khi chưa đủ dữ liệu.
    double? avgSpeedKmh,
  }) = _TrackMetrics;

  factory TrackMetrics.of(List<TrackPoint> points, {DateTime? startedAt}) {
    if (points.isEmpty) return const TrackMetrics();
    var distance = 0.0;
    TrackPoint? prev;
    for (final p in points) {
      if ((p.accuracyM ?? 0) > maxAccuracyM) continue;
      if (prev != null) {
        final d = _haversineM(prev, p);
        final seconds =
            p.recordedAt.difference(prev.recordedAt).inMilliseconds / 1000;
        if (seconds > 0 && d / seconds * 3.6 > maxJumpKmh) continue;
        distance += d;
      }
      prev = p;
    }
    final last = points.last;
    final from = startedAt ?? points.first.recordedAt;
    final hours = last.recordedAt.difference(from).inMilliseconds / 3.6e6;
    return TrackMetrics(
      distanceM: distance,
      currentSpeedKmh: last.speedMps == null ? null : last.speedMps! * 3.6,
      avgSpeedKmh: hours > 0 ? distance / 1000 / hours : null,
    );
  }

  const TrackMetrics._();

  static const maxAccuracyM = 50.0;
  static const maxJumpKmh = 250.0;

  double get distanceKm => distanceM / 1000;
}

const _earthRadiusM = 6371000.0;

double _haversineM(TrackPoint a, TrackPoint b) {
  double rad(double deg) => deg * math.pi / 180;
  final dLat = rad(b.lat - a.lat);
  final dLng = rad(b.lng - a.lng);
  final h =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(rad(a.lat)) *
          math.cos(rad(b.lat)) *
          math.pow(math.sin(dLng / 2), 2);
  return 2 * _earthRadiusM * math.asin(math.sqrt(h));
}
