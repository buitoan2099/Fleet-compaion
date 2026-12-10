import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/data/mappers/trip_mappers.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_settings.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_status.dart';
import 'package:fleet_companion/modules/trip/domain/repositories/trip_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Cài đặt [TripRepository] bằng plugin `vehicle_link`, **giữ** trạng thái
/// chuyến cho cả app.
@LazySingleton(as: TripRepository)
class TripRepositoryImpl implements TripRepository {
  TripRepositoryImpl(this._client) {
    _nativeSub = _client.tripStatusChanges.listen(
      (status) => _emit(status?.toEntity()),
    );
    // Chuyến có thể đang chạy từ trước khi app mở (Android: service sống khi
    // app bị vuốt tắt) → hỏi native ngay.
    unawaited(refresh());
  }

  final link.VehicleLinkClient _client;
  late final StreamSubscription<link.TripStatus?> _nativeSub;
  final _changes = StreamController<TripStatus?>.broadcast();
  TripStatus? _state;

  /// Số trang khi đọc journal: chuyến dài đọc nhiều lần thay vì một lần quá lớn.
  static const _pageSize = 1000;

  @override
  TripStatus? get current => _state;

  /// `Stream.multi`: phát trạng thái hiện tại cho riêng người vừa nghe.
  @override
  Stream<TripStatus?> watchStatus() => Stream.multi((controller) {
    controller.add(_state);
    final sub = _changes.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = sub.cancel;
  });

  @override
  Future<Result<bool>> consumeOpenRequest() =>
      guardNative(_client.consumeOpenTripRequest);

  @override
  Future<Result<TripStatus?>> refresh() async {
    final result = await guardNative(
      () async => (await _client.currentTrip())?.toEntity(),
    );
    if (result case Ok(:final value)) _emit(value);
    return result;
  }

  @override
  Future<Result<String>> start(TripSettings settings) async {
    final result = await guardNative(
      () => _client.startTrip(settings.toLink()),
    );
    // Native cũng báo qua onTripStatusChanged; hỏi lại để chắc có trạng thái
    // ngay khi hàm trả về (Cubit đọc `current` sau start).
    if (result is Ok) await refresh();
    return result;
  }

  @override
  Future<Result<Unit>> resume(TripSettings settings) async {
    final result = await guardNative(() async {
      await _client.resumeTrip(settings.toLink());
      return unit;
    });
    // Lỗi cũng hỏi lại: native có thể vừa đánh dấu lý do gián đoạn mới.
    await refresh();
    return result;
  }

  @override
  Future<Result<Unit>> stop() async {
    final result = await guardNative(() async {
      await _client.stopTrip();
      return unit;
    });
    if (result is Ok) _emit(null);
    return result;
  }

  @override
  Stream<TrackPoint> watchPoints() =>
      _client.trackPoints.map((p) => p.toEntity());

  @override
  Future<Result<List<TrackPoint>>> readPoints(
    String tripId, {
    int afterSeq = 0,
    int limit = _pageSize,
  }) => guardNative(() async {
    final points = await _client.readTrackPoints(
      tripId,
      afterSeq: afterSeq,
      limit: limit,
    );
    return [for (final p in points) p.toEntity()];
  });

  @override
  Stream<List<TrackPoint>> watchTrack(String tripId) =>
      Stream.multi((controller) {
        final points = <TrackPoint>[];
        int lastSeq() => points.isEmpty ? 0 : points.last.seq;

        // Xử lý tuần tự (đọc bù là async): điểm live đến trong lúc đang đọc
        // phải chờ, nếu không sẽ chen vào giữa và làm sai thứ tự.
        var queue = Future<void>.value();
        void enqueue(Future<void> Function() task) =>
            queue = queue.then((_) => controller.isClosed ? null : task());

        Future<bool> catchUp() async {
          final result = await _readAll(tripId, afterSeq: lastSeq());
          switch (result) {
            case Ok(:final value):
              points.addAll(value);
              return true;
            case Err(:final failure):
              controller.addError(failure);
              return false;
          }
        }

        void emit() => controller.add(List.unmodifiable(points));

        Future<void> onLive(TrackPoint p) async {
          if (p.seq <= lastSeq()) return; // đã có (đọc bù lấy trước)
          if (p.seq > lastSeq() + 1 && !await catchUp()) return;
          // Sau khi bù, chỉ nối nếu liền mạch; còn hở thì điểm sau sẽ bù tiếp.
          if (p.seq == lastSeq() + 1) points.add(p);
          emit();
        }

        // Nghe live TRƯỚC khi đọc journal: điểm đến trong lúc đọc không lọt
        // giữa hai bước; trùng thì bỏ theo seq.
        final sub = watchPoints().listen(
          (p) => enqueue(() => onLive(p)),
          onError: controller.addError,
        );
        enqueue(() async {
          if (await catchUp()) emit();
        });
        controller.onCancel = sub.cancel;
      });

  /// Đọc mọi điểm sau [afterSeq], từng trang [_pageSize].
  Future<Result<List<TrackPoint>>> _readAll(
    String tripId, {
    required int afterSeq,
  }) async {
    final all = <TrackPoint>[];
    var after = afterSeq;
    while (true) {
      final result = await readPoints(tripId, afterSeq: after);
      switch (result) {
        case Err(:final failure):
          return Err(failure);
        case Ok(:final value):
          all.addAll(value);
          if (value.length < _pageSize) return Ok(all);
          after = value.last.seq;
      }
    }
  }

  void _emit(TripStatus? next) {
    if (next == _state) return;
    _state = next;
    _changes.add(next);
  }

  /// Singleton sống cả app nên app không gọi; test gọi để dọn.
  Future<void> dispose() async {
    await _nativeSub.cancel();
    await _changes.close();
  }
}
