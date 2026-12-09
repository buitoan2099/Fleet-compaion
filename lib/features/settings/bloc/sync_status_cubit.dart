import 'dart:async';

import 'package:fleet_companion/modules/sync/sync.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

/// Thẻ Đồng bộ trên màn Cài đặt: phản ánh [SyncRepository.watchStatus], nút
/// "Đồng bộ ngay" / "Thử lại". State dùng thẳng [SyncStatus] của module.
@injectable
class SyncStatusCubit extends Cubit<SyncStatus> {
  SyncStatusCubit(this._sync) : super(const SyncStatus()) {
    _sub = _sync.watchStatus().listen(emit);
  }

  final SyncRepository _sync;
  late final StreamSubscription<SyncStatus> _sub;

  /// Người dùng bấm → bỏ thời gian chờ backoff, gửi ngay.
  Future<void> syncNow() => _sync.syncNow(force: true);

  /// Cho các mục bị server từ chối (4xx) gửi lại.
  Future<void> retryFailed() => _sync.retryFailed();

  @override
  Future<void> close() async {
    await _sub.cancel();
    await super.close();
  }
}
