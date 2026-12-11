import 'package:freezed_annotation/freezed_annotation.dart';

part 'evidence_upload_dto.freezed.dart';
part 'evidence_upload_dto.g.dart';

/// Body `POST /uploads`. Server tạo phiên idempotent theo
/// `(chủ, incidentId, sha256)`: gửi lại trả phiên cũ cùng offset hiện tại.
@freezed
abstract class CreateUploadDto with _$CreateUploadDto {
  const factory CreateUploadDto({
    required String incidentId,
    required String fileName,
    required int size,

    /// Hex thường, 64 ký tự – server so khi `complete`.
    required String sha256,
    required String mime,
  }) = _CreateUploadDto;

  factory CreateUploadDto.fromJson(Map<String, dynamic> json) =>
      _$CreateUploadDtoFromJson(json);
}

/// Trả về của `POST /uploads` và `POST /uploads/<id>/complete`. Server gửi
/// thêm `incidentId`, `fileName`, `size`… – chỉ đọc phần app cần.
@freezed
abstract class UploadSessionDto with _$UploadSessionDto {
  const factory UploadSessionDto({
    required String uploadId,

    /// Số byte server đã có – bước sau gửi tiếp từ đây.
    required int offset,

    /// Kích thước chunk server đề xuất.
    required int chunkSize,

    /// `uploading` / `verified`.
    required String state,
  }) = _UploadSessionDto;

  factory UploadSessionDto.fromJson(Map<String, dynamic> json) =>
      _$UploadSessionDtoFromJson(json);
}

/// Body `PUT /incidents/<id>` (id do client tạo → gửi lại = ghi đè).
@freezed
abstract class IncidentUploadDto with _$IncidentUploadDto {
  const factory IncidentUploadDto({
    /// `dtc` / `lowFuel` / `other`.
    required String type,
    required DateTime occurredAt,
    String? tripId,
    @Default('') String note,
    double? lat,
    double? lng,
  }) = _IncidentUploadDto;

  factory IncidentUploadDto.fromJson(Map<String, dynamic> json) =>
      _$IncidentUploadDtoFromJson(json);
}

/// Một file trong `GET /incidents/<id>` (đã xác minh, chưa xoá).
@freezed
abstract class ServerEvidenceDto with _$ServerEvidenceDto {
  const factory ServerEvidenceDto({
    required String uploadId,
    required String sha256,
    required int size,
  }) = _ServerEvidenceDto;

  factory ServerEvidenceDto.fromJson(Map<String, dynamic> json) =>
      _$ServerEvidenceDtoFromJson(json);
}

/// Trả về của `GET /incidents/<id>` – chỉ lấy phần app cần để đối chiếu.
@freezed
abstract class ServerIncidentDto with _$ServerIncidentDto {
  const factory ServerIncidentDto({
    required String id,
    @Default(<ServerEvidenceDto>[]) List<ServerEvidenceDto> evidence,
  }) = _ServerIncidentDto;

  factory ServerIncidentDto.fromJson(Map<String, dynamic> json) =>
      _$ServerIncidentDtoFromJson(json);
}
