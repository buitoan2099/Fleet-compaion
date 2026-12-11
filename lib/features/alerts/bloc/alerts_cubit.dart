import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/alerts/bloc/alerts_state.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/alerts/bloc/alerts_state.dart';

/// Danh sách cảnh báo. Nghe danh sách liên tục (khác Lịch sử): cảnh báo sinh ra ngay lúc
/// người dùng đang xem màn này.
@injectable
class AlertsCubit extends Cubit<AlertsState> {
  AlertsCubit(this._alerts) : super(const AlertsState()) {
    _sub = _alerts.watchAlerts().listen(
      (alerts) =>
          emit(state.copyWith(alerts: alerts, loading: false, failure: null)),
      onError: (Object e) => emit(
        state.copyWith(
          loading: false,
          failure: e is Failure ? e : StorageFailure('$e'),
        ),
      ),
    );
  }

  final AlertRepository _alerts;
  late final StreamSubscription<List<Alert>> _sub;

  void setUnreadOnly({required bool value}) =>
      emit(state.copyWith(unreadOnly: value));

  /// Danh sách tự cập nhật qua stream; trả kết quả để màn báo lỗi.
  Future<Result<Unit>> markRead(String id) => _alerts.markRead(id);

  Future<Result<Unit>> markAllRead() => _alerts.markAllRead();

  @override
  Future<void> close() async {
    await _sub.cancel();
    return await super.close();
  }
}
