import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/data/repositories/vehicle_repository_impl.dart';
import 'package:fleet_companion/modules/vehicle/domain/entities/vehicle_enums.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

class _MockClient extends Mock implements link.VehicleLinkClient;

void main() {
  late _MockClient client;
  late VehicleRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(link.SourceType.simulator);
    registerFallbackValue(link.DrivingScenario.city);
  });

  setUp(() {
    client = _MockClient();
    repo = VehicleRepositoryImpl(client);
  });

  test('connect: đổi enum domain → enum plugin, trả Ok(unit)', () async {
    when(
      () => client.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async {});

    final r = await repo.connect(scenario: DrivingScenario.incident);

    expect(r, const Ok(unit));
    verify(() => client.connect(scenario: link.DrivingScenario.incident))
        .called(1);
  });

  test('readTelemetry: map TelemetrySnapshot → Telemetry', () async {
    when(() => client.readTelemetry()).thenAnswer(
      (_) async => link.TelemetrySnapshot(
        speedKmh: 54.5,
        rpm: 2544,
        fuelPercent: 61,
        coolantC: 80,
        dtcCodes: ['P0301'],
        timestampMs: 1796368800000,
      ),
    );

    final r = await repo.readTelemetry();

    final t = r.valueOrNull!;
    expect(t.speedKmh, 54.5);
    expect(t.rpm, 2544);
    expect(t.dtcCodes, ['P0301']);
    expect(t.hasFaults, isTrue);
    expect(t.readAt, DateTime.fromMillisecondsSinceEpoch(1796368800000));
  });

  test('PlatformException NOT_CONNECTED → Err(NotConnectedFailure)', () async {
    when(() => client.getVehicleInfo()).thenAnswer(
      (_) async => throw PlatformException(
        code: 'NOT_CONNECTED',
        message: 'Chưa kết nối xe',
      ),
    );

    final r = await repo.getVehicleInfo();

    expect(r.failureOrNull, isA<NotConnectedFailure>());
  });

  test('PlatformException NOT_SUPPORTED → Err(NotSupportedFailure)', () async {
    when(
      () => client.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async => throw PlatformException(code: 'NOT_SUPPORTED'));

    final r = await repo.connect(source: VehicleSourceType.ble);

    expect(r.failureOrNull, isA<NotSupportedFailure>());
  });

  test('connectionChanges: map ConnectionEvent → ConnectionStatus', () async {
    final controller = StreamController<link.ConnectionEvent>();
    when(() => client.connectionChanges).thenAnswer((_) => controller.stream);

    final next = repo.connectionChanges.first;
    controller.add(
      const link.ConnectionEvent(connected: false, reason: 'user'),
    );
    final status = await next;

    expect(status.connected, isFalse);
    expect(status.disconnectedByUser, isTrue);
    await controller.close();
  });
}
