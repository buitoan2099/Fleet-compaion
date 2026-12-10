import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/evidence/domain/entities/evidence.dart';
import 'package:fleet_companion/modules/evidence/domain/entities/incident.dart';

/// Sự cố + file bằng chứng trên máy. Việc gửi server nằm ở
/// `EvidenceSyncRepository` (module sync gọi).
abstract interface class EvidenceRepository {
  /// Tạo sự cố (đánh dấu cần gửi). [tripId] = chuyến đang ghi (nếu có).
  Future<Result<String>> createIncident({
    required IncidentType type,
    String? tripId,
    double? lat,
    double? lng,
  });

  Stream<Incident?> watchIncident(String incidentId);

  Future<Result<Unit>> updateNote(String incidentId, String note);

  /// Copy file vào thư mục app → hàng `hashing` → hash trong isolate → `hashed`.
  /// Trả ngay sau khi copy (UI thấy tile), hash chạy tiếp.
  Future<Result<Evidence>> addFile({
    required String incidentId,
    required String sourcePath,
    required EvidenceKind kind,
  });

  /// File của sự cố, mới nhất trước.
  Stream<List<Evidence>> watchEvidence(String incidentId);

  Stream<UploadSummary> watchSummary();

  /// `mismatch` → hash lại file hiện tại, bỏ phiên cũ, tải lại từ đầu.
  Future<Result<Unit>> restart(String evidenceId);

  /// Xoá file trên máy (file đã verified vẫn còn trên server).
  Future<Result<Unit>> delete(String evidenceId);

  /// Dọn `.tmp` + file không còn hàng Drift (app chết giữa lúc copy).
  /// Gọi **một lần** trong bootstrap, trước `runApp`.
  Future<Result<Unit>> cleanUpFiles();
}
