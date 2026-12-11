import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/alert/domain/entities/alert.dart';
import 'package:fleet_companion/modules/alert/domain/entities/alert_detector.dart';
import 'package:fleet_companion/modules/alert/domain/repositories/alert_monitor.dart';
import 'package:fleet_companion/modules/alert/domain/repositories/alert_repository.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';

/// Nối telemetry của xe vào [AlertDetector] rồi lưu qua [AlertRepository].
@LazySingleton(as: AlertMonitor)
class AlertMonitorImpl implements AlertMonitor {
  AlertMonitorImpl(
    this._vehicle,
    this._trips,
    this._alerts,
    @Named(AlertDetector.repeatAfterName) this._repeatAfter,
  );

  final VehicleRepository _vehicle;
  final TripRepository _trips;
  final AlertRepository _alerts;

  /// Khoảng chặn trùng – dev ngắn, prod [AlertDetector.repeatAfter].
  final Duration _repeatAfter;

  final _raised = StreamController<Alert>.broadcast();
  StreamSubscription<void>? _sub;

  @override
  void start() {
    _sub ??= _vehicle
        .watchConnection()
        .map((c) => c is VehicleConnected)
        .distinct()
        // Mỗi lần kết nối: bộ phát hiện mới (lỗi còn đó sau khi kết nối lại
        // sẽ được đề xuất lại, repository chặn trùng). Ngắt → huỷ nghe.
        .switchMap((connected) {
          if (!connected) return const Stream<List<AlertDraft>>.empty();
          final detector = AlertDetector();
          return _vehicle
              .watchTelemetry()
              // Một lần đọc lỗi không được dừng việc nghe cả phiên kết nối.
              .handleError((Object _) {})
              .map((t) => detector.check(t, tripId: _trips.current?.id));
        })
        .where((drafts) => drafts.isNotEmpty)
        // Lần lượt từng lô: kiểm trùng + ghi của lô trước xong mới tới lô sau.
        .asyncMap(_save)
        .listen(null);
  }

  Future<void> _save(List<AlertDraft> drafts) async {
    for (final draft in drafts) {
      final result = await _alerts.raise(draft, repeatAfter: _repeatAfter);
      // Lỗi ghi DB: bỏ cảnh báo này (lần lỗi sau cùng mã sẽ thử lại khi kết
      // nối lại) – không có nơi nào hợp lý để hiện lỗi cho người lái.
      if (result case Ok(value: final alert?)) _raised.add(alert);
    }
  }

  @override
  Stream<Alert> watchRaised() => _raised.stream;

  /// Sống suốt app (singleton) – chỉ test gọi.
  @visibleForTesting
  Future<void> dispose() async {
    await _sub?.cancel();
    await _raised.close();
  }
}
