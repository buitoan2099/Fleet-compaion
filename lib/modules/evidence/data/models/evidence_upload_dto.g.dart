// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evidence_upload_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateUploadDto _$CreateUploadDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_CreateUploadDto', json, ($checkedConvert) {
      final val = _CreateUploadDto(
        incidentId: $checkedConvert('incidentId', (v) => v as String),
        fileName: $checkedConvert('fileName', (v) => v as String),
        size: $checkedConvert('size', (v) => (v as num).toInt()),
        sha256: $checkedConvert('sha256', (v) => v as String),
        mime: $checkedConvert('mime', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$CreateUploadDtoToJson(_CreateUploadDto instance) =>
    <String, dynamic>{
      'incidentId': instance.incidentId,
      'fileName': instance.fileName,
      'size': instance.size,
      'sha256': instance.sha256,
      'mime': instance.mime,
    };

_UploadSessionDto _$UploadSessionDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_UploadSessionDto', json, ($checkedConvert) {
      final val = _UploadSessionDto(
        uploadId: $checkedConvert('uploadId', (v) => v as String),
        offset: $checkedConvert('offset', (v) => (v as num).toInt()),
        chunkSize: $checkedConvert('chunkSize', (v) => (v as num).toInt()),
        state: $checkedConvert('state', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$UploadSessionDtoToJson(_UploadSessionDto instance) =>
    <String, dynamic>{
      'uploadId': instance.uploadId,
      'offset': instance.offset,
      'chunkSize': instance.chunkSize,
      'state': instance.state,
    };

_IncidentUploadDto _$IncidentUploadDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_IncidentUploadDto', json, ($checkedConvert) {
      final val = _IncidentUploadDto(
        type: $checkedConvert('type', (v) => v as String),
        occurredAt: $checkedConvert(
          'occurredAt',
          (v) => DateTime.parse(v as String),
        ),
        tripId: $checkedConvert('tripId', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String? ?? ''),
        lat: $checkedConvert('lat', (v) => (v as num?)?.toDouble()),
        lng: $checkedConvert('lng', (v) => (v as num?)?.toDouble()),
      );
      return val;
    });

Map<String, dynamic> _$IncidentUploadDtoToJson(_IncidentUploadDto instance) =>
    <String, dynamic>{
      'type': instance.type,
      'occurredAt': instance.occurredAt.toIso8601String(),
      'tripId': instance.tripId,
      'note': instance.note,
      'lat': instance.lat,
      'lng': instance.lng,
    };

_ServerEvidenceDto _$ServerEvidenceDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ServerEvidenceDto', json, ($checkedConvert) {
      final val = _ServerEvidenceDto(
        uploadId: $checkedConvert('uploadId', (v) => v as String),
        sha256: $checkedConvert('sha256', (v) => v as String),
        size: $checkedConvert('size', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$ServerEvidenceDtoToJson(_ServerEvidenceDto instance) =>
    <String, dynamic>{
      'uploadId': instance.uploadId,
      'sha256': instance.sha256,
      'size': instance.size,
    };

_ServerIncidentDto _$ServerIncidentDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_ServerIncidentDto', json, ($checkedConvert) {
      final val = _ServerIncidentDto(
        id: $checkedConvert('id', (v) => v as String),
        evidence: $checkedConvert(
          'evidence',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) =>
                        ServerEvidenceDto.fromJson(e as Map<String, dynamic>),
                  )
                  .toList() ??
              const <ServerEvidenceDto>[],
        ),
      );
      return val;
    });

Map<String, dynamic> _$ServerIncidentDtoToJson(_ServerIncidentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'evidence': instance.evidence.map((e) => e.toJson()).toList(),
    };
