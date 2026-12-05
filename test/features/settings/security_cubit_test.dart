import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/settings/presentation/bloc/security_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements AuthRepository;

const _an = AuthUser(id: 'u1', phone: '0901234567', name: 'An');

void main() {
  late _MockAuth auth;
  late StreamController<AuthSession> session;

  setUp(() {
    auth = _MockAuth();
    session = StreamController<AuthSession>.broadcast();
    when(() => auth.watchSession()).thenAnswer((_) => session.stream);
    when(() => auth.availableBiometric())
        .thenAnswer((_) async => BiometricKind.face);
    when(() => auth.disableBiometrics()).thenAnswer((_) async {});
    when(() => auth.logout()).thenAnswer((_) async {});
  });

  tearDown(() => session.close());

  blocTest<SecurityCubit, SecurityState>(
    'đọc loại sinh trắc học + cờ bật từ phiên',
    build: () => SecurityCubit(auth),
    act: (_) => session.add(
      const AuthSession.signedIn(user: _an, biometricEnabled: true),
    ),
    wait: Duration.zero,
    expect: () => [
      const SecurityState(biometricKind: BiometricKind.face),
      const SecurityState(
        biometricKind: BiometricKind.face,
        biometricEnabled: true,
      ),
    ],
  );

  blocTest<SecurityCubit, SecurityState>(
    'bật nhưng quét thất bại (bị khoá) → báo lỗi, công tắc vẫn tắt',
    setUp: () => when(() => auth.enableBiometrics(reason: any(named: 'reason')))
        .thenAnswer(
          (_) async =>
              const Err(BiometricFailure(BiometricFailureReason.lockedOut)),
        ),
    build: () => SecurityCubit(auth),
    act: (c) async {
      await Future<void>.delayed(Duration.zero);
      await c.setBiometric(enabled: true, reason: 'r');
    },
    skip: 1,
    expect: () => [
      const SecurityState(biometricKind: BiometricKind.face, busy: true),
      isA<SecurityState>()
          .having((s) => s.busy, 'busy', false)
          .having((s) => s.biometricEnabled, 'enabled', false)
          .having((s) => s.failure, 'failure', isA<BiometricFailure>()),
    ],
  );

  blocTest<SecurityCubit, SecurityState>(
    'tắt → gọi disableBiometrics, không cần quét',
    build: () => SecurityCubit(auth),
    act: (c) => c.setBiometric(enabled: false, reason: 'r'),
    verify: (_) {
      verify(() => auth.disableBiometrics()).called(1);
      verifyNever(() => auth.enableBiometrics(reason: any(named: 'reason')));
    },
  );

  blocTest<SecurityCubit, SecurityState>(
    'đăng xuất → gọi repository',
    build: () => SecurityCubit(auth),
    act: (c) => c.logout(),
    verify: (_) => verify(() => auth.logout()).called(1),
  );
}
