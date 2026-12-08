import 'dart:async';

import 'package:fleet_companion/features/dashboard/bloc/dashboard_state.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/dashboard/bloc/dashboard_state.dart';

/// Bảng điều khiển: nghe trạng thái kết nối và stream telemetry của
/// [VehicleRepository] (native đẩy lên theo chu kỳ của nó, mặc định 200 ms).
/// Kết nối ở màn Kết nối xe (`ConnectionCubit`); ngắt được cả ở đây.
@injectable
class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit(this._repository, this._auth)
    : super(const DashboardState.disconnected()) {
    _connectionSub = _repository.watchConnection().listen(_onConnection);
    _telemetrySub = _repository.watchTelemetry().listen(_onWatchTelemetry);
  }

  final VehicleRepository _repository;
  final AuthRepository _auth;

  /// Tên gọi trong lời chào: từ cuối của họ tên ("Nguyễn Văn Toàn" → "Toàn"),
  /// vì người Việt gọi nhau bằng tên. `null` khi chưa đăng nhập (router chặn
  /// nên không xảy ra ở Bảng ĐK, nhưng UI vẫn xử lý).
  /// Không đưa vào state: phiên không đổi khi đang ở Bảng ĐK (đăng xuất →
  /// rời khung tab → Cubit bị huỷ).
  String? get driverName => switch (_auth.session) {
    AuthSignedIn(:final user) ||
    AuthLocked(:final user) => user.name.trim().split(RegExp(r'\s+')).last,
    _ => null,
  };

  StreamSubscription<VehicleConnection>? _connectionSub;
  StreamSubscription<Telemetry>? _telemetrySub;

  void _onConnection(VehicleConnection connection) {
    if (isClosed) return;
    switch (connection) {
      case VehicleConnected(:final source, :final info):
        if (state is DashboardConnected) return; // đang đọc rồi
        emit(DashboardState.connected(source: source, info: info));
      case VehicleConnecting():
        emit(const DashboardState.connecting());
      case VehicleDisconnected(:final lost):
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

  void _onWatchTelemetry(Telemetry snapshot) {
    if (isClosed) return;
    if (state case final DashboardConnected s) {
      emit(s.copyWith(telemetry: snapshot));
    }
  }

  /// Ngắt ngay từ Bảng ĐK. Repository đổi trạng thái trước khi gọi native →
  /// [_onConnection] đưa màn về disconnected; lỗi native (nếu có) bỏ qua vì
  /// phía Dart đã coi là ngắt (giống màn Kết nối xe).
  Future<void> disconnect() async {
    await _repository.disconnect();
  }

  @override
  Future<void> close() async {
    await _telemetrySub?.cancel();
    await _connectionSub?.cancel();
    await super.close();
  }
}
