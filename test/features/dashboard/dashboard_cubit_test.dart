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

const _connected = VehicleConnection.connected(
  source: VehicleSourceType.simulator,
  scenario: DrivingScenario.city,
  info: _info,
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
  late StreamController<VehicleConnection> connection;

  setUp(() {
    repo = _MockRepo();
    connection = StreamController<VehicleConnection>.broadcast();
    when(() => repo.watchConnection()).thenAnswer((_) => connection.stream);
    when(() => repo.readTelemetry())
        .thenAnswer((_) async => Ok(_telemetry(30)));
  });

  tearDown(() => connection.close());

  // Chu kỳ dài: chỉ có lần đọc ngay khi connected (không phụ thuộc timer).
  DashboardCubit build() =>
      DashboardCubit.withInterval(repo, const Duration(hours: 1));

  Future<void> tick() => Future<void>.delayed(Duration.zero);

  test('state đầu: disconnected', () {
    expect(build().state, const DashboardState.disconnected());
  });

  blocTest<DashboardCubit, DashboardState>(
    'connected → đọc telemetry ngay',
    build: build,
    act: (_) => connection.add(_connected),
    wait: Duration.zero,
    expect: () => [
      const DashboardState.connected(
        source: VehicleSourceType.simulator,
        info: _info,
      ),
      DashboardState.connected(
        source: VehicleSourceType.simulator,
        info: _info,
        telemetry: _telemetry(30),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'mất kết nối → lost, giữ info + số cuối, dừng đọc',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      connection.add(const VehicleConnection.disconnected(lost: true));
    },
    wait: Duration.zero,
    skip: 2,
    expect: () => [
      DashboardState.lost(
        source: VehicleSourceType.simulator,
        info: _info,
        telemetry: _telemetry(30),
      ),
    ],
    verify: (_) => verify(() => repo.readTelemetry()).called(1),
  );

  blocTest<DashboardCubit, DashboardState>(
    'người dùng ngắt → disconnected',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      connection.add(const VehicleConnection.disconnected());
    },
    wait: Duration.zero,
    skip: 2,
    expect: () => [const DashboardState.disconnected()],
  );

  blocTest<DashboardCubit, DashboardState>(
    'phát disconnected khi đang disconnected → không emit thừa',
    build: build,
    act: (_) => connection.add(const VehicleConnection.disconnected()),
    wait: Duration.zero,
    expect: () => <DashboardState>[],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc lỗi tạm thời → giữ kết nối, gắn readFailure',
    setUp: () =>
        when(() => repo.readTelemetry())
            .thenAnswer((_) async => const Err(NativeFailure('IO'))),
    build: build,
    act: (_) => connection.add(_connected),
    wait: Duration.zero,
    skip: 1,
    expect: () => [
      isA<DashboardConnected>().having(
        (s) => s.readFailure,
        'readFailure',
        isA<NativeFailure>(),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc NOT_CONNECTED → không tự đổi state (chờ repository báo qua stream)',
    setUp: () =>
        when(() => repo.readTelemetry())
            .thenAnswer((_) async => const Err(NotConnectedFailure())),
    build: build,
    act: (_) => connection.add(_connected),
    wait: Duration.zero,
    expect: () => [
      const DashboardState.connected(
        source: VehicleSourceType.simulator,
        info: _info,
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đọc định kỳ theo chu kỳ',
    build: () =>
        DashboardCubit.withInterval(repo, const Duration(milliseconds: 20)),
    act: (_) => connection.add(_connected),
    wait: const Duration(milliseconds: 75),
    verify: (_) =>
        verify(() => repo.readTelemetry()).called(greaterThanOrEqualTo(3)),
  );
}
