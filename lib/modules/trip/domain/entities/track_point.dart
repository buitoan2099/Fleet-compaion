import 'package:freezed_annotation/freezed_annotation.dart';

part 'track_point.freezed.dart';

/// Một điểm GPS của chuyến, đọc từ journal native.
@freezed
abstract class TrackPoint with _$TrackPoint {
  const factory TrackPoint({
    /// Tăng dần từ 1 trong chuyến, không lặp – khoá để ghép live + đọc bù và
    /// nhập DB không trùng.
    required int seq,
    required double lat,
    required double lng,

    /// Giờ GPS của điểm (UTC).
    required DateTime recordedAt,
    double? speedMps,
    double? headingDeg,

    /// Bán kính sai số (m). Điểm sai số lớn bị bỏ khi tính quãng đường, không bỏ khi ghi.
    double? accuracyM,
  }) = _TrackPoint;
}
