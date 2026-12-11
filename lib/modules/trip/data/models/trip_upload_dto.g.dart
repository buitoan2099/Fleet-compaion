// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_upload_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripUploadDto _$TripUploadDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_TripUploadDto', json, ($checkedConvert) {
  final val = _TripUploadDto(
    startedAt: $checkedConvert('startedAt', (v) => DateTime.parse(v as String)),
    status: $checkedConvert('status', (v) => v as String),
    endedAt: $checkedConvert(
      'endedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    interruptReason: $checkedConvert('interruptReason', (v) => v as String?),
    distanceM: $checkedConvert('distanceM', (v) => (v as num?)?.toDouble()),
    pausedMs: $checkedConvert('pausedMs', (v) => (v as num?)?.toInt() ?? 0),
  );
  return val;
});

Map<String, dynamic> _$TripUploadDtoToJson(_TripUploadDto instance) =>
    <String, dynamic>{
      'startedAt': instance.startedAt.toIso8601String(),
      'status': instance.status,
      'endedAt': instance.endedAt?.toIso8601String(),
      'interruptReason': instance.interruptReason,
      'distanceM': instance.distanceM,
      'pausedMs': instance.pausedMs,
    };

_TrackPointUploadDto _$TrackPointUploadDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_TrackPointUploadDto', json, ($checkedConvert) {
  final val = _TrackPointUploadDto(
    seq: $checkedConvert('seq', (v) => (v as num).toInt()),
    lat: $checkedConvert('lat', (v) => (v as num).toDouble()),
    lng: $checkedConvert('lng', (v) => (v as num).toDouble()),
    recordedAtMs: $checkedConvert('recordedAtMs', (v) => (v as num).toInt()),
    speedMps: $checkedConvert('speedMps', (v) => (v as num?)?.toDouble()),
    headingDeg: $checkedConvert('headingDeg', (v) => (v as num?)?.toDouble()),
    accuracyM: $checkedConvert('accuracyM', (v) => (v as num?)?.toDouble()),
  );
  return val;
});

Map<String, dynamic> _$TrackPointUploadDtoToJson(
  _TrackPointUploadDto instance,
) => <String, dynamic>{
  'seq': instance.seq,
  'lat': instance.lat,
  'lng': instance.lng,
  'recordedAtMs': instance.recordedAtMs,
  'speedMps': instance.speedMps,
  'headingDeg': instance.headingDeg,
  'accuracyM': instance.accuracyM,
};

_PointsAckDto _$PointsAckDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_PointsAckDto', json, ($checkedConvert) {
      final val = _PointsAckDto(
        ackSeq: $checkedConvert('ackSeq', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$PointsAckDtoToJson(_PointsAckDto instance) =>
    <String, dynamic>{'ackSeq': instance.ackSeq};

_TripPointsDto _$TripPointsDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_TripPointsDto', json, ($checkedConvert) {
      final val = _TripPointsDto(
        points: $checkedConvert(
          'points',
          (v) => (v as List<dynamic>)
              .map(
                (e) => TrackPointUploadDto.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$TripPointsDtoToJson(_TripPointsDto instance) =>
    <String, dynamic>{
      'points': instance.points.map((e) => e.toJson()).toList(),
    };
