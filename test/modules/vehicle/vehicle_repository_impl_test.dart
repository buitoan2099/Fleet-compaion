import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/vehicle/data/repositories/vehicle_repository_impl.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

class _MockClient extends Mock implements link.VehicleLinkClient;

const _info = VehicleInfo(
  vin: 'MHFXW42G8M4000001',
  model: 'Toyota Vios',
  plate: '51H-123.45',
  fuelCapacityL: 42,
);

link.VehicleInfo _linkInfo() => link.VehicleInfo(
  vin: 'MHFXW42G8M4000001',
  model: 'Toyota Vios',
  plate: '51H-123.45',
  fuelCapacityL: 42,
);

void main() {
  late _MockClient client;
  late StreamController<link.ConnectionEvent> native;
  late VehicleRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(link.SourceType.simulator);
    registerFallbackValue(link.DrivingScenario.city);
  });

  setUp(() {
    client = _MockClient();
    native = StreamController<link.ConnectionEvent>.broadcast();
    when(() => client.connectionChanges).thenAnswer((_) => native.stream);
    when(
      () => client.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async {});
    when(() => client.getVehicleInfo()).thenAnswer((_) async => _linkInfo());
    when(() => client.disconnect()).thenAnswer((_) async {});
    repo = VehicleRepositoryImpl(client);
    clearInteractions(client); // bỏ lần disconnect() lúc khởi tạo
  });

  tearDown(() async {
    await repo.dispose();
    await native.close();
  });

  test(
    'khởi tạo: ngắt native còn sót (hot restart), trạng thái disconnected',
    () async {
      final fresh = VehicleRepositoryImpl(client);

      verify(() => client.disconnect()).called(1);
      expect(fresh.connection, const VehicleConnection.disconnected());
      await fresh.dispose();
    },
  );

  test('watchConnection: phát trạng thái hiện tại ngay, rồi connecting → connected', () async {
    final states = <VehicleConnection>[];
    final sub = repo.watchConnection().listen(states.add);

    await repo.connect(scenario: DrivingScenario.highway);
    await Future<void>.delayed(Duration.zero);

    expect(states, [
      const VehicleConnection.disconnected(),
      const VehicleConnection.connecting(
        source: VehicleSourceType.simulator,
        scenario: DrivingScenario.highway,
      ),
      const VehicleConnection.connected(
        source: VehicleSourceType.simulator,
        scenario: DrivingScenario.highway,
        info: _info,
      ),
    ]);
    await sub.cancel();
  });

  test(
    'connect OK nhưng getVehicleInfo lỗi → ngắt native, disconnected(failure)',
    () async {
      when(() => client.getVehicleInfo())
          .thenAnswer((_) async => throw PlatformException(code: 'IO'));

      final r = await repo.connect();

      expect(r.failureOrNull, isA<NativeFailure>());
      expect(
        repo.connection,
        isA<VehicleDisconnected>().having(
          (c) => c.failure,
          'failure',
          isA<NativeFailure>(),
        ),
      );
      verify(() => client.disconnect()).called(1);
    },
  );

  test('NOT_SUPPORTED (BLE) → disconnected(NotSupportedFailure)', () async {
    when(
      () => client.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async => throw PlatformException(code: 'NOT_SUPPORTED'));

    final r = await repo.connect(source: VehicleSourceType.ble);

    expect(r.failureOrNull, isA<NotSupportedFailure>());
    expect(
      repo.connection,
      isA<VehicleDisconnected>().having(
        (c) => c.failure,
        'failure',
        isA<NotSupportedFailure>(),
      ),
    );
  });

  test(
    'disconnect trong lúc đang connecting → không nhảy sang connected',
    () async {
      final gate = Completer<void>();
      when(
        () => client.connect(
          source: any(named: 'source'),
          scenario: any(named: 'scenario'),
        ),
      ).thenAnswer((_) => gate.future);

      final pending = repo.connect();
      expect(repo.connection, isA<VehicleConnecting>());

      await repo.disconnect();
      gate.complete(); // native kết nối xong "muộn"
      final r = await pending;

      expect(r.failureOrNull, isA<CancelledFailure>());
      expect(repo.connection, const VehicleConnection.disconnected());
      verify(() => client.disconnect())
          .called(2); // disconnect() + dọn kết nối đến muộn
    },
  );

  test('đang connected → gọi connect lần nữa bị bỏ qua', () async {
    await repo.connect();
    await repo.connect();

    verify(
      () => client.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).called(1);
  });

  test('native báo mất kết nối → disconnected(lost: true)', () async {
    await repo.connect();

    native.add(
      const link.ConnectionEvent(connected: false, reason: 'link_lost'),
    );
    await Future<void>.delayed(Duration.zero);

    expect(repo.connection, const VehicleConnection.disconnected(lost: true));
  });

  test('đọc telemetry NOT_CONNECTED khi đang connected → lost', () async {
    await repo.connect();
    when(
      () => client.readTelemetry(),
    ).thenAnswer((_) async => throw PlatformException(code: 'NOT_CONNECTED'));

    final r = await repo.readTelemetry();

    expect(r.failureOrNull, isA<NotConnectedFailure>());
    expect(repo.connection, const VehicleConnection.disconnected(lost: true));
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

    final t = (await repo.readTelemetry()).valueOrNull!;

    expect(t.speedKmh, 54.5);
    expect(t.dtcCodes, ['P0301']);
    expect(t.readAt, DateTime.fromMillisecondsSinceEpoch(1796368800000));
  });

  group('watchTelemetry', () {
    late StreamController<link.TelemetrySnapshot> snapshots;

    link.TelemetrySnapshot snapshot(double speed) => link.TelemetrySnapshot(
      speedKmh: speed,
      rpm: 2544,
      fuelPercent: 61,
      coolantC: 80,
      dtcCodes: ['P0301'],
      timestampMs: 1796368800000,
    );

    setUp(() {
      snapshots = StreamController<link.TelemetrySnapshot>.broadcast();
      when(() => client.telemetry).thenAnswer((_) => snapshots.stream);
    });

    tearDown(() => snapshots.close());

    test('map từng TelemetrySnapshot → Telemetry, đúng thứ tự', () async {
      // Nghe trước rồi mới phát: broadcast bỏ sự kiện khi chưa có người nghe.
      final got = repo.watchTelemetry().map((t) => t.speedKmh).take(2).toList();
      snapshots
        ..add(snapshot(54.5))
        ..add(snapshot(55));
      expect(await got, [54.5, 55]);
    });

    test('đọc chung một stream của client (không mở kênh mới)', () async {
      final a = repo.watchTelemetry().listen((_) {});
      final b = repo.watchTelemetry().listen((_) {});
      await Future<void>.delayed(Duration.zero);
      expect(snapshots.hasListener, isTrue);
      await a.cancel();
      await b.cancel();
      // Hết người nghe → stream của client được huỷ → native onCancel.
      expect(snapshots.hasListener, isFalse);
    });
  });

  group('setTelemetryPeriod', () {
    test('gọi client đúng chu kỳ → Ok', () async {
      when(() => client.setTelemetryPeriod(500)).thenAnswer((_) async {});
      final r = await repo.setTelemetryPeriod(500);
      expect(r, const Ok(unit));
      verify(() => client.setTelemetryPeriod(500)).called(1);
    });

    test('native lỗi → Err, không ném', () async {
      when(
        () => client.setTelemetryPeriod(any()),
      ).thenAnswer((_) async => throw PlatformException(code: 'NOT_SUPPORTED'));
      final r = await repo.setTelemetryPeriod(500);
      expect(r, isA<Err<Unit>>());
    });
  });
}
