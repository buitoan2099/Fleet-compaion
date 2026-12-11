import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/alert/domain/entities/alert.dart';

/// Cảnh báo lưu trên máy (Drift). Chưa gửi server: "Đã đọc", "Đã xử lý" chỉ
/// ở máy này.
abstract interface class AlertRepository {
  /// Mới nhất trước, tối đa [limit]. Phát lại mỗi khi bảng đổi.
  Stream<List<Alert>> watchAlerts({int limit = 200});

  /// Số chưa đọc (badge tab Cảnh báo).
  Stream<int> watchUnreadCount();

  /// `null` = không có / đã xoá.
  Stream<Alert?> watchAlert(String id);

  /// Lưu [draft] trừ khi đã có cảnh báo cùng `key` trong [repeatAfter]
  /// trước `draft.occurredAt`. Trả cảnh báo đã tạo, `null` nếu bỏ vì trùng.
  Future<Result<Alert?>> raise(
    AlertDraft draft, {
    required Duration repeatAfter,
  });

  Future<Result<Unit>> markRead(String id);

  Future<Result<Unit>> markAllRead();

  /// Đánh dấu đã xử lý (và đã đọc). Gọi lại không đổi giờ đã ghi.
  Future<Result<Unit>> markHandled(String id);

  /// Gắn sự cố (màn Ghi nhận sự cố) đã tạo từ cảnh báo.
  Future<Result<Unit>> linkIncident(String id, String incidentId);
}
