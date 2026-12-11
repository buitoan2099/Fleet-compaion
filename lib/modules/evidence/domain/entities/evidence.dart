import 'package:freezed_annotation/freezed_annotation.dart';

part 'evidence.freezed.dart';

/// `hashing → hashed → uploading → verified`. Dừng hẳn: [mismatch] (server
/// tính hash khác, hoặc file trên máy đổi kích thước sau khi hash) ·
/// [missingFile] (file không còn đọc được).
enum EvidenceState {
  hashing,
  hashed,
  uploading,
  verified,
  mismatch,
  missingFile;

  /// Còn việc phải làm (đang kiểm / chờ / đang tải).
  bool get isActive => this == hashing || this == hashed || this == uploading;

  bool get isError => this == mismatch || this == missingFile;
}

enum EvidenceKind { photo, video }

/// Một file bằng chứng (ảnh / video) của một sự cố.
@freezed
abstract class Evidence with _$Evidence {
  const factory Evidence({
    required String id,
    required String incidentId,
    required String fileName,
    required EvidenceKind kind,
    required int sizeBytes,
    required EvidenceState state,
    required int uploadedBytes,
    required DateTime createdAt,
    String? sha256,

    /// Đường dẫn **tuyệt đối** đã resolve (để UI hiện ảnh) – repository tính
    /// khi đọc, không lưu (Drift chỉ giữ đường dẫn tương đối).
    String? localPath,
  }) = _Evidence;

  const Evidence._();

  double get progress => sizeBytes == 0 ? 0 : uploadedBytes / sizeBytes;
}

/// Cho nút tròn nổi: tổng các file chưa xong / lỗi.
@freezed
abstract class UploadSummary with _$UploadSummary {
  const factory UploadSummary({
    /// `hashing` / `hashed` / `uploading`.
    @Default(0) int activeCount,

    /// `mismatch` / `missingFile`.
    @Default(0) int errorCount,
    @Default(0) int uploadedBytes,
    @Default(0) int totalBytes,

    /// Sự cố có file đang tải (hoặc lỗi) gần nhất – nút nổi mở màn Ghi nhận sự cố của nó.
    String? latestIncidentId,
  }) = _UploadSummary;

  const UploadSummary._();

  double get progress => totalBytes == 0 ? 0 : uploadedBytes / totalBytes;

  bool get isVisible => activeCount > 0 || errorCount > 0;
}
