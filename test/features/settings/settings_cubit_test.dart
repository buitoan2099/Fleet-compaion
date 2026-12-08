import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/settings/bloc/settings_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements AuthRepository;

class _MockVehicle extends Mock implements VehicleRepository;

const _an = AuthUser(id: 'u1', phone: '0901234567', name: 'An');

void main() {
  late _MockAuth auth;
  late StreamController<AuthSession> session;
  late _MockVehicle vehicle;
  late StreamController<VehicleConnection> connection;

  setUp(() {
    auth = _MockAuth();
    session = StreamController<AuthSession>.broadcast();
    when(() => auth.watchSession()).thenAnswer((_) => session.stream);
    when(() => auth.availableBiometric())
        .thenAnswer((_) async => BiometricKind.face);
    when(() => auth.disableBiometrics()).thenAnswer((_) async {});
    when(() => auth.logout()).thenAnswer((_) async {});
    vehicle = _MockVehicle();
    connection = StreamController<VehicleConnection>.broadcast();
    when(() => vehicle.connection)
        .thenReturn(const VehicleConnection.disconnected());
    when(vehicle.watchConnection).thenAnswer((_) => connection.stream);
  });

  tearDown(() async {
    await session.close();
    await connection.close();
  });

  test('nguồn xe ban đầu lấy từ kết nối hiện tại', () async {
    when(() => vehicle.connection).thenReturn(
      const VehicleConnection.connecting(
        source: VehicleSourceType.simulator,
        scenario: DrivingScenario.city,
      ),
    );
    final cubit = SettingsCubit(auth, vehicle);
    expect(cubit.state.vehicleSource, VehicleSourceType.simulator);
    await cubit.close();
  });

  blocTest<SettingsCubit, SettingsState>(
    'nguồn xe đổi theo kết nối: ngắt → null, nối BLE → ble',
    build: () => SettingsCubit(auth, vehicle),
    act: (_) async {
      await Future<void>.delayed(Duration.zero); // qua lần đọc sinh trắc học
      connection
        ..add(const VehicleConnection.disconnected())
        ..add(
          const VehicleConnection.connecting(
            source: VehicleSourceType.ble,
            scenario: DrivingScenario.city,
          ),
        );
    },
    // "ngắt" trùng trạng thái hiện tại (null) → Cubit không phát lại.
    expect: () => [
      const SettingsState(biometricKind: BiometricKind.face),
      const SettingsState(
        biometricKind: BiometricKind.face,
        vehicleSource: VehicleSourceType.ble,
      ),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'đọc loại sinh trắc học + cờ bật từ phiên',
    build: () => SettingsCubit(auth, vehicle),
    act: (_) => session.add(
      const AuthSession.signedIn(user: _an, biometricEnabled: true),
    ),
    wait: Duration.zero,
    expect: () => [
      const SettingsState(biometricKind: BiometricKind.face),
      const SettingsState(
        biometricKind: BiometricKind.face,
        biometricEnabled: true,
      ),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'bật nhưng quét thất bại (bị khoá) → báo lỗi, công tắc vẫn tắt',
    setUp: () => when(() => auth.enableBiometrics(reason: any(named: 'reason')))
        .thenAnswer(
          (_) async =>
              const Err(BiometricFailure(BiometricFailureReason.lockedOut)),
        ),
    build: () => SettingsCubit(auth, vehicle),
    act: (c) async {
      await Future<void>.delayed(Duration.zero);
      await c.setBiometric(enabled: true, reason: 'r');
    },
    skip: 1,
    expect: () => [
      const SettingsState(biometricKind: BiometricKind.face, busy: true),
      isA<SettingsState>()
          .having((s) => s.busy, 'busy', false)
          .having((s) => s.biometricEnabled, 'enabled', false)
          .having((s) => s.failure, 'failure', isA<BiometricFailure>()),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'tắt → gọi disableBiometrics, không cần quét',
    build: () => SettingsCubit(auth, vehicle),
    act: (c) => c.setBiometric(enabled: false, reason: 'r'),
    verify: (_) {
      verify(() => auth.disableBiometrics()).called(1);
      verifyNever(() => auth.enableBiometrics(reason: any(named: 'reason')));
    },
  );

  blocTest<SettingsCubit, SettingsState>(
    'đăng xuất → gọi repository',
    build: () => SettingsCubit(auth, vehicle),
    act: (c) => c.logout(),
    verify: (_) => verify(() => auth.logout()).called(1),
  );
}
