import 'dart:async';

import 'package:fleet_companion/features/connection/presentation/bloc/connection_state.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/connection/presentation/bloc/connection_state.dart';

/// Màn 03: giữ lựa chọn nguồn + kịch bản, gọi connect / disconnect.
/// Trạng thái kết nối thật lấy từ [VehicleRepository.watchConnection].
///
/// Cubit (không Bloc): chỉ có hàm người dùng gọi + 1 stream; bấm "Kết nối"
/// 2 lần đã được repository chặn.
@injectable
class ConnectionCubit extends Cubit<ConnectionScreenState> {
  ConnectionCubit(VehicleRepository repository)
    : _repository = repository,
      super(_merge(const ConnectionScreenState(), repository.connection)) {
    _sub = _repository.watchConnection().listen(_onConnection);
  }

  final VehicleRepository _repository;
  late final StreamSubscription<VehicleConnection> _sub;

  bool get _editable => state.connection is VehicleDisconnected;

  void selectSource(VehicleSourceType source) {
    if (_editable) emit(state.copyWith(source: source));
  }

  void selectScenario(DrivingScenario scenario) {
    if (_editable) emit(state.copyWith(scenario: scenario));
  }

  /// Thành công / lỗi đều về qua stream → không cần đọc `Result` ở đây.
  Future<void> connect() async {
    await _repository.connect(source: state.source, scenario: state.scenario);
  }

  Future<void> disconnect() async {
    await _repository.disconnect();
  }

  void _onConnection(VehicleConnection connection) {
    if (!isClosed) emit(_merge(state, connection));
  }

  /// Đang / đã kết nối → hiện đúng nguồn + kịch bản đang dùng.
  static ConnectionScreenState _merge(
    ConnectionScreenState state,
    VehicleConnection connection,
  ) => switch (connection) {
    VehicleConnecting(:final source, :final scenario) ||
    VehicleConnected(:final source, :final scenario) => state.copyWith(
      connection: connection,
      source: source,
      scenario: scenario,
    ),
    VehicleDisconnected() => state.copyWith(connection: connection),
  };

  @override
  Future<void> close() async {
    await _sub.cancel();
    await super.close();
  }
}
