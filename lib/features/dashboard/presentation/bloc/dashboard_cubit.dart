import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

export 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_state.dart';

/// Bảng điều khiển – **bản tạm**: kết nối xe rồi hỏi native mỗi [pollInterval].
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
    : super(const DashboardDisconnected(scenario: DrivingScenario.city)) {
    _connectionSub = _repository.connectionChanges.listen(_onConnectionChanged);
  }

  final VehicleRepository _repository;
  final Duration pollInterval;

  StreamSubscription<ConnectionStatus>? _connectionSub;
  Timer? _poller;

  /// Đang chờ một lần đọc → bỏ qua nhịp timer kế tiếp, tránh chồng lời gọi
  /// khi native trả chậm hơn [pollInterval].
  bool _reading = false;

  void selectScenario(DrivingScenario scenario) {
    final s = state;
    if (s is DashboardDisconnected) {
      emit(DashboardDisconnected(scenario: scenario));
    }
  }

  Future<void> connect() async {
    if (state is! DashboardDisconnected) return;
    final scenario = state.scenario;
    emit(DashboardConnecting(scenario: scenario));

    final result = await _repository
        .connect(scenario: scenario)
        .then((r) => r.flatMapAsync((_) => _repository.getVehicleInfo()));
    if (isClosed) return;

    switch (result) {
      case Ok(:final value):
        emit(DashboardConnected(scenario: scenario, info: value));
        _startPolling();
      case Err(:final failure):
        emit(DashboardDisconnected(scenario: scenario, failure: failure));
    }
  }

  Future<void> disconnect() async {
    _stopPolling();
    final scenario = state.scenario;
    // Ngắt lỗi cũng coi như đã ngắt: phía native đã bỏ nguồn hoặc chưa từng có.
    await _repository.disconnect();
    if (!isClosed) emit(DashboardDisconnected(scenario: scenario));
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
        case Err(failure: NotConnectedFailure() && final failure):
          // Native đã mất nguồn → về trạng thái chưa kết nối.
          _stopPolling();
          emit(DashboardDisconnected(scenario: s.scenario, failure: failure));
        case Err(:final failure):
          // Lỗi tạm thời: giữ kết nối, hiện cảnh báo, nhịp sau đọc lại.
          emit(s.copyWith(readFailure: failure));
      }
    } finally {
      _reading = false;
    }
  }

  void _onConnectionChanged(ConnectionStatus status) {
    if (status.connected || isClosed) return;
    final s = state;
    if (s is DashboardConnected) {
      _stopPolling();
      emit(DashboardDisconnected(scenario: s.scenario));
    }
  }

  @override
  Future<void> close() async {
    _stopPolling();
    await _connectionSub?.cancel();
    await super.close();
  }
}
