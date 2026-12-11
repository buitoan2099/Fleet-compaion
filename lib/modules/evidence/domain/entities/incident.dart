import 'package:freezed_annotation/freezed_annotation.dart';

part 'incident.freezed.dart';

/// Loại sự cố – tên enum là giá trị gửi server (`type`).
enum IncidentType { dtc, lowFuel, other }

/// Sự cố do tài xế ghi nhận; bằng chứng (`Evidence`) gắn theo `id`.
@freezed
abstract class Incident with _$Incident {
  const factory Incident({
    required String id,
    required IncidentType type,
    required DateTime occurredAt,
    @Default('') String note,
    String? tripId,
    double? lat,
    double? lng,

    /// `null` = **nháp**: file chỉ ở trên máy, chưa gửi gì lên server. Bấm
    /// "Gửi sự cố" → có giá trị, hàng đợi đồng bộ mới gửi sự cố + file.
    DateTime? submittedAt,
  }) = _Incident;

  const Incident._();

  bool get submitted => submittedAt != null;
}

/// Một dòng danh sách sự cố: sự cố + đếm file theo trạng thái (cho chữ
/// "n bằng chứng", "đang tải", "lỗi").
@freezed
abstract class IncidentOverview with _$IncidentOverview {
  const factory IncidentOverview({
    required Incident incident,
    @Default(0) int fileCount,

    /// Chưa xong (`hashing` / `hashed` / `uploading`).
    @Default(0) int activeCount,

    /// `mismatch` / `missingFile`.
    @Default(0) int errorCount,
  }) = _IncidentOverview;

  const IncidentOverview._();

  /// Nháp không ghi chú, không file – màn sự cố mở rồi bỏ.
  bool get isEmptyDraft =>
      !incident.submitted && fileCount == 0 && incident.note.trim().isEmpty;
}
