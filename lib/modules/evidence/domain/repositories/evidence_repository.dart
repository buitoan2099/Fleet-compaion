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

  /// Mọi sự cố trên máy (cả nháp), mới nhất trước, kèm đếm file.
  Stream<List<IncidentOverview>> watchIncidents();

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

  /// Nháp → chỉ xoá trên máy. Đã gửi và có phiên trên server → báo server
  /// xoá (`DELETE`) trước, được mới xoá trên máy; mất mạng →
  /// `Err`, không xoá gì.
  Future<Result<Unit>> delete(String evidenceId);

  /// "Gửi sự cố": hết nháp → hàng đợi đồng bộ gửi sự cố + file. Không cần
  /// mạng (gửi khi có mạng). Gọi lại → không đổi gì.
  Future<Result<Unit>> submit(String incidentId);

  /// Hỏi server (`GET /incidents/<id>`) sau khi gửi xong: file trên máy đã
  /// xác minh mà server không có (server mất dữ liệu) → đưa về hàng đợi tải lại.
  /// Server chưa có sự cố → không làm gì (hàng đợi sẽ gửi).
  Future<Result<Unit>> refreshFromServer(String incidentId);

  /// Dọn `.tmp` + file không còn hàng Drift (app chết giữa lúc copy).
  /// Gọi **một lần** trong bootstrap, trước `runApp`.
  Future<Result<Unit>> cleanUpFiles();
}
