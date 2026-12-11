import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/trip/bloc/trip_state.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

export 'package:fleet_companion/features/trip/bloc/trip_state.dart';

/// Màn Chuyến đi (tab) và màn đang ghi. Trạng thái chuyến nằm ở
/// [TripRepository]; Cubit nghe trạng thái + lộ trình của chuyến hiện tại.
///
/// Cubit (không Bloc như spec ghi `TripRecordingBloc`): chỉ có hàm người dùng
/// gọi + stream; bấm Bắt đầu 2 lần đã được native chặn (`TRIP_ACTIVE`) và lớp
/// loading toàn app che màn trong lúc gọi.
@injectable
class TripCubit extends Cubit<TripScreenState> {
  TripCubit(this._trips, this._location, this._notifications)
    : super(TripScreenState(status: _trips.current)) {
    _statusSub = _trips.watchStatus().listen(_onStatus);
  }

  final TripRepository _trips;
  final LocationRepository _location;
  final NotificationPermissionRepository _notifications;
  late final StreamSubscription<TripStatus?> _statusSub;
  StreamSubscription<List<TrackPoint>>? _trackSub;
  String? _trackId;

  /// Đủ quyền để bắt đầu (ít nhất "khi dùng app"); lỗi đọc quyền → coi như chưa đủ.
  Future<bool> hasLocationPermission() async =>
      switch (await _location.check()) {
        Ok(:final value) => value.canRecord,
        Err() => false,
      };

  /// Android, chưa có quyền thông báo mà còn hỏi được → hỏi. Không chặn việc bắt đầu:
  /// thiếu quyền thì Android chỉ ẩn thông báo "Đang ghi". Android tự thôi hiện
  /// hộp thoại sau 2 lần từ chối → gọi mỗi lần bắt đầu vẫn an toàn.
  Future<void> askNotificationsIfNeeded() async {
    if (!_notifications.neededForTripRecording) return;
    if (await _notifications.check() case Ok(
      value: NotificationAccess.denied,
    )) {
      await _notifications.request();
    }
  }

  Future<Result<String>> start(TripSettings settings) => _trips.start(settings);

  /// Ghi tiếp chuyến đang gián đoạn (cùng chuyến, điểm nối tiếp).
  Future<Result<Unit>> resume(TripSettings settings) => _trips.resume(settings);

  Future<Result<Unit>> stop() => _trips.stop();

  /// App quay lại từ nền: chuyến có thể đã bị gián đoạn.
  Future<void> refresh() => _trips.refresh();

  void _onStatus(TripStatus? status) {
    if (isClosed) return;
    emit(state.copyWith(status: status));
    final id = status?.id;
    if (id != _trackId) _watchTrack(id);
  }

  void _watchTrack(String? id) {
    unawaited(_trackSub?.cancel());
    _trackSub = null;
    _trackId = id;
    if (id == null) {
      emit(
        state.copyWith(
          points: const [],
          metrics: const TrackMetrics(),
          trackFailure: null,
        ),
      );
      return;
    }
    _trackSub = _trips
        .watchTrack(id)
        .listen(
          (points) {
            if (isClosed) return;
            emit(
              state.copyWith(
                points: points,
                metrics: TrackMetrics.of(
                  points,
                  startedAt: state.status?.elapsedFrom,
                ),
                trackFailure: null,
              ),
            );
          },
          onError: (Object error) {
            if (error is Failure && !isClosed) {
              emit(state.copyWith(trackFailure: error));
            }
          },
        );
  }

  @override
  Future<void> close() async {
    await _statusSub.cancel();
    await _trackSub?.cancel();
    await super.close();
  }
}
