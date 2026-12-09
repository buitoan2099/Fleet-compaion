import 'package:fleet_companion/core/result/result.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_status.freezed.dart';

/// Tình trạng hàng đợi đồng bộ, để UI hiện "còn N mục chờ gửi".
@freezed
abstract class SyncStatus with _$SyncStatus {
  const factory SyncStatus({
    /// Số mục còn dữ liệu chưa lên server (kể cả mục đang chờ thử lại).
    @Default(0) int pending,

    /// Số mục lỗi không tự thử lại (4xx) – cần `SyncRepository.retryFailed`.
    @Default(0) int failed,
    @Default(false) bool running,

    /// Lỗi gần nhất (để hiện / ghi log); `null` khi lượt gần nhất thành công.
    Failure? lastFailure,
  }) = _SyncStatus;
}
