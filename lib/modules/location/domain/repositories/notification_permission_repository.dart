import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/domain/entities/notification_access.dart';

/// Quyền thông báo cho chuyến đi. Thiếu thì vẫn ghi được, chỉ mất thông báo:
/// Android – "Đang ghi" của foreground service bị ẩn; iOS – không báo khi gián
/// đoạn (Live Activity không cần quyền này).
/// Nằm ở module `location` vì là quyền phục vụ ghi chuyến, cùng chỗ quyền vị trí.
abstract interface class NotificationPermissionRepository {
  /// Ghi chuyến có cần quyền này không. Android: thông báo foreground service.
  /// iOS: thông báo "Chuyến đi bị gián đoạn" (và "Đang ghi" khi không có Live
  /// Activity). `false` → màn xin quyền ẩn bước thông báo, bấm Bắt đầu không hỏi.
  bool get neededForTripRecording;

  Future<Result<NotificationAccess>> check();

  /// Hỏi nếu còn hỏi được; đã bị chặn thì trả ngay, không hiện hộp thoại.
  Future<Result<NotificationAccess>> request();
}
