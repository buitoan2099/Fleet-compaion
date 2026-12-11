import 'package:freezed_annotation/freezed_annotation.dart';

part 'trip_upload_dto.freezed.dart';
part 'trip_upload_dto.g.dart';

/// Body `PUT /trips/<id>`.
@freezed
abstract class TripUploadDto with _$TripUploadDto {
  const factory TripUploadDto({
    required DateTime startedAt,
    required String status,
    DateTime? endedAt,
    String? interruptReason,
    double? distanceM,

    /// Tổng thời gian không ghi (ms) – trừ khỏi `endedAt − startedAt`.
    @Default(0) int pausedMs,
  }) = _TripUploadDto;

  factory TripUploadDto.fromJson(Map<String, dynamic> json) =>
      _$TripUploadDtoFromJson(json);
}

/// Một điểm trong body `PUT /trips/<id>/points`.
@freezed
abstract class TrackPointUploadDto with _$TrackPointUploadDto {
  const factory TrackPointUploadDto({
    required int seq,
    required double lat,
    required double lng,
    required int recordedAtMs,
    double? speedMps,
    double? headingDeg,
    double? accuracyM,
  }) = _TrackPointUploadDto;

  factory TrackPointUploadDto.fromJson(Map<String, dynamic> json) =>
      _$TrackPointUploadDtoFromJson(json);
}

/// Trả về của `PUT /trips/<id>/points`.
@freezed
abstract class PointsAckDto with _$PointsAckDto {
  const factory PointsAckDto({
    /// seq lớn nhất server có đủ, liền mạch từ 1.
    required int ackSeq,
  }) = _PointsAckDto;

  factory PointsAckDto.fromJson(Map<String, dynamic> json) =>
      _$PointsAckDtoFromJson(json);
}

/// Trả về của `GET /trips/<id>/points` – điểm đúng như client đã gửi.
@freezed
abstract class TripPointsDto with _$TripPointsDto {
  const factory TripPointsDto({required List<TrackPointUploadDto> points}) =
      _TripPointsDto;

  factory TripPointsDto.fromJson(Map<String, dynamic> json) =>
      _$TripPointsDtoFromJson(json);
}
