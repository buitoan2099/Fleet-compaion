import 'dart:async';
import 'dart:developer' as developer;

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/data/mappers/vehicle_link_mappers.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/telemetry.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_connection.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:fleet_companion/modules/vehicle/domain/repositories/vehicle_repository.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

/// Cài đặt [VehicleRepository] bằng plugin `vehicle_link`, **giữ** trạng thái
/// kết nối cho cả app.
///
/// `guardNative` đổi `PlatformException` (NOT_CONNECTED, NOT_SUPPORTED…) sang
/// [Failure]; lớp trên chỉ thấy [Result].
@LazySingleton(as: VehicleRepository)
class VehicleRepositoryImpl implements VehicleRepository {
  VehicleRepositoryImpl(this._client) {
    _nativeSub = _client.connectionChanges.listen(_onNativeEvent);
    // Hot restart: phía Dart mới tinh nhưng native có thể vẫn đang kết nối từ
    // phiên trước → ngắt để hai bên cùng bắt đầu "chưa kết nối".
    unawaited(guardNative(_client.disconnect));
  }

  final link.VehicleLinkClient _client;
  late final StreamSubscription<link.ConnectionEvent> _nativeSub;
  final _changes = StreamController<VehicleConnection>.broadcast();

  VehicleConnection _state = const VehicleConnection.disconnected();

  /// Tăng mỗi lần connect / disconnect. Lần connect chạy xong mà thấy số đã
  /// đổi → có disconnect chen vào giữa → kết quả đó lỗi thời, bỏ.
  int _generation = 0;
  final _latencies = <int>[];

  @override
  VehicleConnection get connection => _state;

  /// `Stream.multi`: mỗi người nghe có controller riêng → phát được trạng thái
  /// hiện tại cho riêng người vừa nghe (broadcast không nhớ giá trị cuối).
  @override
  Stream<VehicleConnection> watchConnection() => Stream.multi((controller) {
    controller.add(_state);
    final sub = _changes.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = sub.cancel;
  });

  @override
  Future<Result<Unit>> connect({
    VehicleSourceType source = VehicleSourceType.simulator,
    DrivingScenario scenario = DrivingScenario.city,
  }) async {
    if (_state is! VehicleDisconnected) return const Ok(unit);
    final generation = ++_generation;
    _emit(VehicleConnection.connecting(source: source, scenario: scenario));

    final result = await guardNative(() async {
      await _client.connect(
        source: source.toLink(),
        scenario: scenario.toLink(),
      );
      return (await _client.getVehicleInfo()).toEntity();
    });

    if (generation != _generation) {
      // disconnect() đã chen vào: native có thể vừa kết nối xong → ngắt lại.
      await guardNative(_client.disconnect);
      return const Err(CancelledFailure());
    }

    switch (result) {
      case Ok(:final value):
        _emit(
          VehicleConnection.connected(
            source: source,
            scenario: scenario,
            info: value,
          ),
        );
        return const Ok(unit);
      case Err(:final failure):
        // connect có thể đã thành công, chỉ getVehicleInfo lỗi → native vẫn
        // giữ nguồn. Ngắt để Dart và native khớp nhau.
        await guardNative(_client.disconnect);
        _emit(VehicleConnection.disconnected(failure: failure));
        return Err(failure);
    }
  }

  @override
  Future<Result<Unit>> disconnect() {
    _generation++; // huỷ lần connect đang chạy (nếu có)
    _emit(const VehicleConnection.disconnected());
    return guardNative(() async {
      await _client.disconnect();
      return unit;
    });
  }

  @override
  Stream<Telemetry> watchTelemetry() => _client.telemetry.map((s) {
    _measureLatency(s.timestampMs);
    return s.toEntity();
  });

  @override
  Future<Result<Telemetry>> readTelemetry() async {
    final result = await guardNative(
      () async => (await _client.readTelemetry()).toEntity(),
    );
    // Native mất nguồn mà không kịp báo → lần đọc kế tiếp phát hiện.
    if (result case Err(failure: NotConnectedFailure())
        when _state is VehicleConnected) {
      _emit(const VehicleConnection.disconnected(lost: true));
    }
    return result;
  }

  /// Native báo kết nối đổi. Chỉ quan tâm "mất kết nối" khi đang connected;
  /// `connected = true` bỏ qua vì repository tự chuyển sang connected sau khi
  /// đã có thông tin xe.
  void _onNativeEvent(link.ConnectionEvent event) {
    if (event.connected || _state is! VehicleConnected) return;
    _emit(VehicleConnection.disconnected(lost: event.reason != 'user'));
  }

  void _emit(VehicleConnection next) {
    if (next == _state) return;
    _state = next;
    _changes.add(next);
  }

  /// Singleton sống cả app nên app không gọi; test gọi để dọn.
  /// Không dùng `@disposeMethod`: đăng ký `as: VehicleRepository` → code sinh
  /// gọi `dispose()` trên interface (không có) → lỗi biên dịch.
  Future<void> dispose() async {
    await _nativeSub.cancel();
    await _changes.close();
  }

  /// Đo độ trễ giữa native <-> dart
  /// Cả hai dùng giờ hệ thống (`currentTimeMillis` <->`millisecondsSinceEpoch`).
  void _measureLatency(int nativeMs) {
    if (kReleaseMode) return;
    _latencies.add(DateTime.now().millisecondsSinceEpoch - nativeMs);
    if (_latencies.length < 100) return;
    _latencies.sort();
    developer.log(
      'p50=${_latencies[49]} ms · p95=${_latencies[94]} ms',
      name: 'telemetry',
    );
    _latencies.clear();
  }

  @override
  Future<Result<Unit>> setTelemetryPeriod(int periodMs) {
    return guardNative(() async {
      await _client.setTelemetryPeriod(periodMs);
      return unit;
    });
  }
}
