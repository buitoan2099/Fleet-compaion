import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

export 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_state.dart';

/// Bảng điều khiển – **bản polling**: nghe trạng thái kết nối của
/// [VehicleRepository]; khi connected thì đọc telemetry mỗi [pollInterval].
/// Kết nối / ngắt nằm ở màn 03 (`ConnectionCubit`).
@injectable
class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(VehicleRepository repository)
    : this._(repository, const Duration(seconds: 1));

  /// Cho test: đổi chu kỳ đọc để test chạy nhanh.
  @visibleForTesting
  DashboardCubit.withInterval(
    VehicleRepository repository,
    Duration pollInterval,
  ) : this._(repository, pollInterval);

  DashboardCubit._(this._repository, this.pollInterval)
    : super(const DashboardState.disconnected()) {
    _connectionSub = _repository.watchConnection().listen(_onConnection);
  }

  final VehicleRepository _repository;
  final Duration pollInterval;

  StreamSubscription<VehicleConnection>? _connectionSub;
  Timer? _poller;

  /// Đang chờ một lần đọc → bỏ qua nhịp timer kế tiếp, tránh chồng lời gọi
  /// khi native trả chậm hơn [pollInterval].
  bool _reading = false;

  void _onConnection(VehicleConnection connection) {
    if (isClosed) return;
    switch (connection) {
      case VehicleConnected(:final source, :final info):
        if (state is DashboardConnected) return; // đang đọc rồi
        emit(DashboardState.connected(source: source, info: info));
        _startPolling();
      case VehicleConnecting():
        _stopPolling();
        emit(const DashboardState.connecting());
      case VehicleDisconnected(:final lost):
        _stopPolling();
        final s = state;
        if (lost && s is DashboardConnected) {
          emit(
            DashboardState.lost(
              source: s.source,
              info: s.info,
              telemetry: s.telemetry,
            ),
          );
        } else if (s is! DashboardDisconnected) {
          // Kiểm tra để lần phát đầu (trùng state ban đầu) không emit thừa.
          emit(const DashboardState.disconnected());
        }
    }
  }

  void _startPolling() {
    _stopPolling();
    unawaited(_read()); // đọc ngay, không đợi nhịp đầu
    _poller = Timer.periodic(pollInterval, (_) => unawaited(_read()));
  }

  void _stopPolling() {
    _poller?.cancel();
    _poller = null;
  }

  Future<void> _read() async {
    if (_reading) return;
    _reading = true;
    try {
      final result = await _repository.readTelemetry();
      final s = state;
      if (isClosed || s is! DashboardConnected) return;

      switch (result) {
        case Ok(:final value):
          emit(s.copyWith(telemetry: value, readFailure: null));
        case Err(failure: NotConnectedFailure()):
          // Chỉ repository ghi trạng thái kết nối: nó tự chuyển sang
          // disconnected(lost) → _onConnection xử lý.
          return;
        case Err(:final failure):
          // Lỗi tạm thời: giữ kết nối, hiện cảnh báo, nhịp sau đọc lại.
          emit(s.copyWith(readFailure: failure));
      }
    } finally {
      _reading = false;
    }
  }

  @override
  Future<void> close() async {
    _stopPolling();
    await _connectionSub?.cancel();
    await super.close();
  }
}
