import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/dashboard/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements VehicleRepository;

class _MockAuth extends Mock implements AuthRepository;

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

const _connectedState = DashboardState.connected(
  source: VehicleSourceType.simulator,
  info: _info,
);

DashboardState _withTelemetry(Telemetry t) => DashboardState.connected(
  source: VehicleSourceType.simulator,
  info: _info,
  telemetry: t,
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
  late _MockAuth auth;
  late StreamController<VehicleConnection> connection;
  late StreamController<Telemetry> telemetry;

  setUp(() {
    repo = _MockRepo();
    auth = _MockAuth();
    when(() => auth.session).thenReturn(const AuthSession.signedOut());
    connection = StreamController<VehicleConnection>.broadcast();
    telemetry = StreamController<Telemetry>.broadcast();
    when(() => repo.watchConnection()).thenAnswer((_) => connection.stream);
    when(() => repo.watchTelemetry()).thenAnswer((_) => telemetry.stream);
  });

  tearDown(() async {
    await connection.close();
    await telemetry.close();
  });

  DashboardCubit build() => DashboardCubit(repo, auth);

  /// Cho stream giao sự kiện (broadcast giao bất đồng bộ).
  Future<void> tick() => Future<void>.delayed(Duration.zero);

  test('state đầu: disconnected; nghe cả 2 stream ngay khi tạo', () async {
    final cubit = build();
    expect(cubit.state, const DashboardState.disconnected());
    verify(() => repo.watchConnection()).called(1);
    verify(() => repo.watchTelemetry()).called(1);
    await cubit.close();
  });

  blocTest<DashboardCubit, DashboardState>(
    'connected → chờ mẫu đầu, rồi nhận telemetry từng mẫu',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      telemetry
        ..add(_telemetry(30))
        ..add(_telemetry(31));
    },
    expect: () => [
      _connectedState,
      _withTelemetry(_telemetry(30)),
      _withTelemetry(_telemetry(31)),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'chưa kết nối → bỏ qua telemetry',
    build: build,
    act: (_) => telemetry.add(_telemetry(30)),
    expect: () => <DashboardState>[],
  );

  blocTest<DashboardCubit, DashboardState>(
    'đang connecting → bỏ qua telemetry',
    build: build,
    act: (_) async {
      connection.add(
        const VehicleConnection.connecting(
          source: VehicleSourceType.simulator,
          scenario: DrivingScenario.city,
        ),
      );
      await tick();
      telemetry.add(_telemetry(30));
    },
    expect: () => [const DashboardState.connecting()],
  );

  blocTest<DashboardCubit, DashboardState>(
    'mất kết nối → lost giữ số cuối; mẫu đến trễ sau đó bị bỏ',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      telemetry.add(_telemetry(30));
      await tick();
      connection.add(const VehicleConnection.disconnected(lost: true));
      await tick();
      telemetry.add(_telemetry(99));
    },
    skip: 2,
    expect: () => [
      DashboardState.lost(
        source: VehicleSourceType.simulator,
        info: _info,
        telemetry: _telemetry(30),
      ),
    ],
  );

  blocTest<DashboardCubit, DashboardState>(
    'người dùng ngắt → disconnected',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      connection.add(const VehicleConnection.disconnected());
    },
    skip: 1,
    expect: () => [const DashboardState.disconnected()],
  );

  blocTest<DashboardCubit, DashboardState>(
    'phát disconnected khi đang disconnected → không emit thừa',
    build: build,
    act: (_) => connection.add(const VehicleConnection.disconnected()),
    expect: () => <DashboardState>[],
  );

  blocTest<DashboardCubit, DashboardState>(
    'kết nối lại → connected mới (chưa có số), stream telemetry vẫn dùng tiếp',
    build: build,
    act: (_) async {
      connection.add(_connected);
      await tick();
      telemetry.add(_telemetry(30));
      await tick();
      connection.add(const VehicleConnection.disconnected());
      await tick();
      connection.add(_connected);
      await tick();
      telemetry.add(_telemetry(40));
    },
    skip: 3,
    expect: () => [_connectedState, _withTelemetry(_telemetry(40))],
  );

  test('disconnect → gọi repository.disconnect', () async {
    when(() => repo.disconnect()).thenAnswer((_) async => const Ok(unit));
    final cubit = build();
    await cubit.disconnect();
    verify(() => repo.disconnect()).called(1);
    await cubit.close();
  });

  group('driverName', () {
    AuthSession signedIn(String name) => AuthSession.signedIn(
      user: AuthUser(id: 'u1', phone: '0901234567', name: name),
    );

    test('lấy từ cuối của họ tên', () {
      when(() => auth.session).thenReturn(signedIn('  Nguyễn Văn  Toàn '));
      expect(build().driverName, 'Toàn');
    });

    test('tên một từ → giữ nguyên', () {
      when(() => auth.session).thenReturn(signedIn('An'));
      expect(build().driverName, 'An');
    });

    test('chưa đăng nhập → null', () {
      expect(build().driverName, isNull);
    });
  });

  test('close → huỷ nghe cả 2 stream', () async {
    final cubit = build();
    await tick();
    expect(connection.hasListener, isTrue);
    expect(telemetry.hasListener, isTrue);
    await cubit.close();
    expect(connection.hasListener, isFalse);
    expect(telemetry.hasListener, isFalse);
  });
}
