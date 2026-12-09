import 'package:fleet_companion/modules/sync/domain/entities/sync_status.dart';

/// Quyết định **khi nào** gửi dữ liệu chờ lên server và thử lại khi lỗi.
/// Gửi gì / gửi thế nào do module sở hữu dữ liệu lo (vd `TripSyncRepository`).
///
/// Chạy khi: [start], mạng có lại, có dữ liệu mới, tới hạn thử lại (backoff
/// `2^n` giây, tối đa 5 phút). Chỉ chạy khi app đang chạy.
abstract interface class SyncRepository {
  /// Phát ngay tình trạng hiện tại khi nghe, sau đó mọi thay đổi.
  Stream<SyncStatus> watchStatus();

  /// Bắt đầu nghe mạng + dữ liệu mới và chạy lượt đầu. Gọi một lần khi app mở.
  void start();

  /// Chạy một lượt ngay. [force] bỏ qua thời gian chờ thử lại (vd vừa đăng nhập).
  Future<void> syncNow({bool force = false});

  /// Cho các mục lỗi 4xx thử lại (sau khi đã sửa nguyên nhân).
  Future<void> retryFailed();
}
