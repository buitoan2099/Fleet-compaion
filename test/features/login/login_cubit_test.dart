import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/login/presentation/bloc/login_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements AuthRepository;

const _an = AuthUser(id: 'u1', phone: '0901234567', name: 'An');

void main() {
  late _MockAuth auth;

  setUp(() {
    auth = _MockAuth();
    when(() => auth.session).thenReturn(const AuthSession.signedOut());
    when(
      () => auth.login(
        phone: any(named: 'phone'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Ok(unit));
    when(() => auth.unlockWithBiometrics(reason: any(named: 'reason')))
        .thenAnswer((_) async => const Ok(unit));
    when(() => auth.logout()).thenAnswer((_) async {});
  });

  group('state đầu', () {
    test('phiên locked → điền SĐT, có nút sinh trắc học', () {
      when(() => auth.session).thenReturn(
        const AuthSession.locked(user: _an, kind: BiometricKind.fingerprint),
      );

      final s = LoginCubit(auth).state;

      expect(s.phone, _an.phone);
      expect(s.lockedUser, _an);
      expect(s.biometricKind, BiometricKind.fingerprint);
    });

    test('bị đăng xuất do phiên hết hạn → mang lỗi để báo', () {
      when(
        () => auth.session,
      ).thenReturn(const AuthSession.signedOut(reason: UnauthorizedFailure()));

      expect(LoginCubit(auth).state.failure, isA<UnauthorizedFailure>());
    });
  });

  blocTest<LoginCubit, LoginState>(
    'ô trống → không gửi',
    build: () => LoginCubit(auth),
    act: (c) => c.submit(),
    expect: () => <LoginState>[],
    verify: (_) => verifyNever(
      () => auth.login(
        phone: any(named: 'phone'),
        password: any(named: 'password'),
      ),
    ),
  );

  blocTest<LoginCubit, LoginState>(
    'SĐT sai định dạng → hiện lỗi, không gọi API; sửa SĐT → ẩn lỗi',
    build: () => LoginCubit(auth),
    act: (c) async {
      c
        ..phoneChanged('09012')
        ..passwordChanged('123456');
      await c.submit();
      c.phoneChanged('090123');
    },
    skip: 2,
    expect: () => [
      const LoginState(
        phone: '09012',
        password: '123456',
        showPhoneError: true,
      ),
      const LoginState(phone: '090123', password: '123456'),
    ],
    verify: (_) => verifyNever(
      () => auth.login(
        phone: any(named: 'phone'),
        password: any(named: 'password'),
      ),
    ),
  );

  blocTest<LoginCubit, LoginState>(
    'sai mật khẩu → submitting rồi failure',
    setUp: () => when(
      () => auth.login(
        phone: any(named: 'phone'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => const Err(UnauthorizedFailure())),
    build: () => LoginCubit(auth),
    act: (c) async {
      c
        ..phoneChanged(_an.phone)
        ..passwordChanged('sai');
      await c.submit();
    },
    skip: 2,
    expect: () => [
      LoginState(phone: _an.phone, password: 'sai', submitting: true),
      LoginState(
        phone: _an.phone,
        password: 'sai',
        failure: const UnauthorizedFailure(),
      ),
    ],
  );

  blocTest<LoginCubit, LoginState>(
    'bấm Đăng nhập 2 lần liên tiếp → chỉ gọi API 1 lần',
    build: () => LoginCubit(auth),
    act: (c) async {
      c
        ..phoneChanged(_an.phone)
        ..passwordChanged('123456');
      await Future.wait([c.submit(), c.submit()]);
    },
    verify: (_) =>
        verify(() => auth.login(phone: _an.phone, password: '123456'))
            .called(1),
  );

  blocTest<LoginCubit, LoginState>(
    'quét sinh trắc học bị huỷ → không báo lỗi',
    setUp: () {
      when(() => auth.session).thenReturn(
        const AuthSession.locked(user: _an, kind: BiometricKind.face),
      );
      when(() => auth.unlockWithBiometrics(reason: any(named: 'reason')))
          .thenAnswer((_) async => const Err(CancelledFailure()));
    },
    build: () => LoginCubit(auth),
    act: (c) => c.unlockWithBiometrics('r'),
    expect: () => [
      isA<LoginState>().having((s) => s.submitting, 'submitting', true),
      isA<LoginState>()
          .having((s) => s.submitting, 'submitting', false)
          .having((s) => s.failure, 'failure', isNull),
    ],
  );

  blocTest<LoginCubit, LoginState>(
    'đăng nhập tài khoản khác → logout, về form trống',
    setUp: () => when(
      () => auth.session,
    ).thenReturn(const AuthSession.locked(user: _an, kind: BiometricKind.face)),
    build: () => LoginCubit(auth),
    act: (c) => c.useAnotherAccount(),
    expect: () => [const LoginState()],
    verify: (_) => verify(() => auth.logout()).called(1),
  );
}
