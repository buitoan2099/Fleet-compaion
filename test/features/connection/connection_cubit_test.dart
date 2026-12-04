import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/connection/presentation/bloc/connection_cubit.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements VehicleRepository;

void main() {
  late _MockRepo repo;
  late StreamController<VehicleConnection> connection;

  setUpAll(() {
    registerFallbackValue(VehicleSourceType.simulator);
    registerFallbackValue(DrivingScenario.city);
  });

  setUp(() {
    repo = _MockRepo();
    connection = StreamController<VehicleConnection>.broadcast();
    when(() => repo.connection)
        .thenReturn(const VehicleConnection.disconnected());
    when(() => repo.watchConnection()).thenAnswer((_) => connection.stream);
    when(
      () => repo.connect(
        source: any(named: 'source'),
        scenario: any(named: 'scenario'),
      ),
    ).thenAnswer((_) async => const Ok(unit));
    when(() => repo.disconnect()).thenAnswer((_) async => const Ok(unit));
  });

  tearDown(() => connection.close());

  test('state đầu lấy từ repository.connection', () {
    when(() => repo.connection).thenReturn(
      const VehicleConnection.connected(
        source: VehicleSourceType.simulator,
        scenario: DrivingScenario.highway,
        info: VehicleInfo(vin: 'V', model: 'M', plate: 'P', fuelCapacityL: 40),
      ),
    );

    final state = ConnectionCubit(repo).state;

    expect(state.scenario, DrivingScenario.highway);
    expect(state.connection, isA<VehicleConnected>());
  });

  blocTest<ConnectionCubit, ConnectionScreenState>(
    'chọn nguồn + kịch bản khi chưa kết nối',
    build: () => ConnectionCubit(repo),
    act: (c) => c
      ..selectSource(VehicleSourceType.ble)
      ..selectScenario(DrivingScenario.incident),
    expect: () => const [
      ConnectionScreenState(source: VehicleSourceType.ble),
      ConnectionScreenState(
        source: VehicleSourceType.ble,
        scenario: DrivingScenario.incident,
      ),
    ],
  );

  blocTest<ConnectionCubit, ConnectionScreenState>(
    'connect gửi đúng kịch bản đang chọn',
    build: () => ConnectionCubit(repo),
    act: (c) async {
      c.selectScenario(DrivingScenario.highway);
      await c.connect();
    },
    verify: (_) =>
        verify(() => repo.connect(scenario: DrivingScenario.highway)).called(1),
  );

  blocTest<ConnectionCubit, ConnectionScreenState>(
    'đi theo stream; đang connecting thì không đổi được lựa chọn',
    build: () => ConnectionCubit(repo),
    act: (c) async {
      connection.add(
        const VehicleConnection.connecting(
          source: VehicleSourceType.simulator,
          scenario: DrivingScenario.highway,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      c.selectScenario(DrivingScenario.incident); // bị bỏ qua
    },
    expect: () => const [
      ConnectionScreenState(
        scenario: DrivingScenario.highway,
        connection: VehicleConnection.connecting(
          source: VehicleSourceType.simulator,
          scenario: DrivingScenario.highway,
        ),
      ),
    ],
  );
}
