import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements VehicleRepository;

const _info = VehicleInfo(
  vin: 'MHFXW42G8M4000001',
  model: 'Toyota Vios',
  plate: '51H-123.45',
  fuelCapacityL: 42,
);

Telemetry _telemetry(double speed) => Telemetry(
  speedKmh: speed,
  rpm: 1760,
  fuelPercent: 62,
  coolantC: 70,
  dtcCodes: const [],
  readAt: DateTime(2026, 12, 4, 9),
);

void main() {
  late _MockRepo repo;
  late StreamController<ConnectionStatus> connection;

  setUpAll(() {
    registerFallbackValue(DrivingScenario.city);
    registerFallbackValue(VehicleSourceType.simulator);
  });

  setUp(() {
    repo = _MockRepo();
    connection = StreamController<ConnectionStatus>.broadcast();
    when(() => repo.connectionChanges).thenAnswer((_) => connection.stream);
    when(
      () => repo.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async => const Ok(unit));
    when(() => repo.getVehicleInfo()).thenAnswer((_) async => const Ok(_info));
    when(() => repo.disconnect()).thenAnswer((_) async => const Ok(unit));
    when(() => repo.readTelemetry())
        .thenAnswer((_) async => Ok(_telemetry(30)));
  });

  tearDown(() => connection.close());

  // Chu kỳ dài để chỉ có lần đọc ngay khi kết nối (không phụ thuộc timer).
  DashboardCubit build() =>
      DashboardCubit.withInterval(repo, const Duration(hours: 1));

  test('trạng thái đầu: chưa kết nối, kịch bản city', () {
    expect(
      build().state,
      const DashboardDisconnected(scenario: DrivingScenario.city),
    );
  });

  blocTest<DashboardCubit, DashboardState>(
    'đổi kịch bản khi chưa kết nối',
    build: build,
    act: (c) => c.selectScenario(DrivingScenario.incident),
    expect: () => [
      const DashboardDisconnected(scenario: DrivingScenario.incident),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'connect thành công → connecting → connected → có telemetry ngay',
    build: build,
    act: (c) => c.connect(),
    wait: Duration.zero,
    expect: () => [
      const DashboardConnecting(scenario: DrivingScenario.city),
      const DashboardConnected(scenario: DrivingScenario.city, info: _info),
      DashboardConnected(
        scenario: DrivingScenario.city,
        info: _info,
        telemetry: _telemetry(30),
      ),
    ],
    verify: (_) => verify(() => repo.connect()).called(1),
  );

  blocTest<DashboardCubit, DashboardState>(
    'connect lỗi NOT_SUPPORTED → về chưa kết nối kèm lỗi, không đọc telemetry',
    setUp: () => when(
      () => repo.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async => const Err(NotSupportedFailure('BLE'))),
    build: build,
    act: (c) => c.connect(),
    expect: () => [
      const DashboardConnecting(scenario: DrivingScenario.city),
      isA<DashboardDisconnected>().having(
        (s) => s.failure,
        'failure',
        isA<NotSupportedFailure>(),
      ),
    ],
    verify: (_) {
      verifyNever(() => repo.getVehicleInfo());
      verifyNever(() => repo.readTelemetry());
    },
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc telemetry lỗi tạm thời → giữ kết nối, gắn readFailure',
    setUp: () =>
        when(() => repo.readTelemetry())
            .thenAnswer((_) async => const Err(NativeFailure('IO'))),
    build: build,
    act: (c) => c.connect(),
    wait: Duration.zero,
    skip: 2, // connecting, connected
    expect: () => [
      isA<DashboardConnected>().having(
        (s) => s.readFailure,
        'readFailure',
        isA<NativeFailure>(),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc telemetry NOT_CONNECTED → về chưa kết nối',
    setUp: () =>
        when(() => repo.readTelemetry())
            .thenAnswer((_) async => const Err(NotConnectedFailure())),
    build: build,
    act: (c) => c.connect(),
    wait: Duration.zero,
    skip: 2,
    expect: () => [
      isA<DashboardDisconnected>().having(
        (s) => s.failure,
        'failure',
        isA<NotConnectedFailure>(),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'native báo mất kết nối → về chưa kết nối',
    build: build,
    act: (c) async {
      await c.connect();
      await Future<void>.delayed(Duration.zero);
      connection.add(
        const ConnectionStatus(connected: false, reason: 'link_lost'),
      );
    },
    wait: Duration.zero,
    skip: 3, // connecting, connected, telemetry
    expect: () => [const DashboardDisconnected(scenario: DrivingScenario.city)],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc định kỳ theo chu kỳ',
    build: () =>
        DashboardCubit.withInterval(repo, const Duration(milliseconds: 20)),
    act: (c) => c.connect(),
    wait: const Duration(milliseconds: 75),
    verify: (_) =>
        verify(() => repo.readTelemetry()).called(greaterThanOrEqualTo(3)),
  );

  blocTest<DashboardCubit, DashboardState>(
    'disconnect → dừng đọc, về chưa kết nối',
    build: build,
    act: (c) async {
      await c.connect();
      await c.disconnect();
    },
    wait: Duration.zero,
    skip: 2,
    expect: () => [
      isA<
        DashboardConnected
      >(), // telemetry đầu tiên (có thể đến trước disconnect)
      const DashboardDisconnected(scenario: DrivingScenario.city),
    ],
    verify: (_) => verify(() => repo.disconnect()).called(1),
  );
}
