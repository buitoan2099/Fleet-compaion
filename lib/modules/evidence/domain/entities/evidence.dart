import 'package:freezed_annotation/freezed_annotation.dart';

enum EvidenceState {
  hashing,
  hashed,
  uploading,
  verified,
  mismatch,
  missingFile,
}

enum EvidenceKind {photo, video}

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
    String? sha256,
    String? localPath,
}) = _Evidence;

  const Evidence._();

  double get progress=> sizeBytes == 0?0: uploadedBytes / sizeBytes;
}