import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/location/domain/entities/notification_access.dart';

/// Quyền thông báo. Android cần để hiện thông báo "Đang ghi chuyến" của
/// foreground service (thiếu thì service vẫn chạy nhưng thông báo bị ẩn).
/// Nằm ở module `location` vì là quyền phục vụ ghi chuyến, cùng chỗ quyền vị trí.
abstract interface class NotificationPermissionRepository {
  /// Ghi chuyến có cần quyền này không. Android: có (thông báo foreground
  /// service). iOS: không – hệ thống tự hiện chỉ báo vị trí; iOS chỉ hỏi được
  /// một lần → để dành cho lúc cần thật (cảnh báo), không hỏi khi ghi chuyến.
  bool get neededForTripRecording;

  Future<Result<NotificationAccess>> check();

  /// Hỏi nếu còn hỏi được; đã bị chặn thì trả ngay, không hiện hộp thoại.
  Future<Result<NotificationAccess>> request();
}
