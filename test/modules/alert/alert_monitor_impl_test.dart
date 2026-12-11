import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:fleet_companion/modules/alert/data/repositories/alert_monitor_impl.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockVehicle extends Mock implements VehicleRepository;

class _MockTrips extends Mock implements TripRepository;

class _MockAlerts extends Mock implements AlertRepository;

void main() {
  late _MockVehicle vehicle;
  late _MockTrips trips;
  late _MockAlerts alerts;
  late StreamController<VehicleConnection> connection;
  late StreamController<Telemetry> telemetry;
  late AlertMonitorImpl monitor;

  final t0 = DateTime.utc(2026, 12, 11, 9);
  const info = VehicleInfo(
    vin: 'VIN',
    model: 'Sim',
    plate: '51A-00000',
    fuelCapacityL: 50,
  );
  const connected = VehicleConnection.connected(
    source: VehicleSourceType.simulator,
    scenario: DrivingScenario.incident,
    info: info,
  );

  Telemetry reading(List<String> codes) => Telemetry(
    speedKmh: 40,
    rpm: 1500,
    fuelPercent: 50,
    coolantC: 88,
    dtcCodes: codes,
    readAt: t0,
  );

  setUpAll(() {
    registerFallbackValue(
      AlertDraft(type: AlertType.dtc, key: 'k', occurredAt: t0),
    );
    registerFallbackValue(Duration.zero);
  });

  setUp(() {
    vehicle = _MockVehicle();
    trips = _MockTrips();
    alerts = _MockAlerts();
    connection = StreamController.broadcast();
    telemetry = StreamController.broadcast();
    when(vehicle.watchConnection).thenAnswer((_) => connection.stream);
    when(vehicle.watchTelemetry).thenAnswer((_) => telemetry.stream);
    when(() => trips.current)
        .thenReturn(TripStatus.recording(id: 't1', startedAt: t0, lastSeq: 3));
    when(() => alerts.raise(any(), repeatAfter: any(named: 'repeatAfter')))
        .thenAnswer((inv) async {
          final d = inv.positionalArguments.first as AlertDraft;
          return Ok(
            Alert(
              id: d.key,
              type: d.type,
              occurredAt: d.occurredAt,
              tripId: d.tripId,
              code: d.code,
            ),
          );
        });
    monitor = AlertMonitorImpl(
      vehicle,
      trips,
      alerts,
      AlertDetector.repeatAfter,
    )..start();
  });

  tearDown(() async {
    await monitor.dispose();
    await connection.close();
    await telemetry.close();
  });

  test(
    'đã kết nối: mã lỗi mới → lưu (kèm chuyến đang ghi) và phát raised',
    () async {
      final raised = <Alert>[];
      monitor.watchRaised().listen(raised.add);

      connection.add(connected);
      await pumpEventQueue();
      telemetry
        ..add(reading([]))
        ..add(reading(['P0301']))
        ..add(reading(['P0301']));
      await pumpEventQueue();

      final captured = verify(
        () =>
            alerts.raise(captureAny(), repeatAfter: AlertDetector.repeatAfter),
      ).captured;
      expect(captured, hasLength(1));
      expect((captured.single as AlertDraft).tripId, 't1');
      expect(raised.map((a) => a.code), ['P0301']);
    },
  );

  test('repository bỏ vì trùng (null) → không phát raised', () async {
    when(() => alerts.raise(any(), repeatAfter: any(named: 'repeatAfter')))
        .thenAnswer((_) async => const Ok(null));
    final raised = <Alert>[];
    monitor.watchRaised().listen(raised.add);

    connection.add(connected);
    await pumpEventQueue();
    telemetry.add(reading(['P0301']));
    await pumpEventQueue();

    expect(raised, isEmpty);
  });

  test('ngắt kết nối → thôi nghe; kết nối lại → bộ phát hiện mới', () async {
    connection.add(connected);
    await pumpEventQueue();
    telemetry.add(reading(['P0301']));
    await pumpEventQueue();

    connection.add(const VehicleConnection.disconnected());
    await pumpEventQueue();
    telemetry.add(reading(['P0171']));
    await pumpEventQueue();
    verify(() => alerts.raise(any(), repeatAfter: any(named: 'repeatAfter')))
        .called(1);

    connection.add(connected);
    await pumpEventQueue();
    // Cùng mã như phiên trước vẫn được đề xuất lại (repository chặn trùng).
    telemetry.add(reading(['P0301']));
    await pumpEventQueue();
    verify(() => alerts.raise(any(), repeatAfter: any(named: 'repeatAfter')))
        .called(1);
  });
}
