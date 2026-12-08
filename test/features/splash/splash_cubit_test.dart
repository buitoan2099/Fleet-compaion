import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/splash/bloc/splash_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuth extends Mock implements AuthRepository;

void main() {
  late _MockAuth auth;

  setUp(() => auth = _MockAuth());

  SplashCubit build({Duration slowAfter = const Duration(seconds: 1)}) =>
      SplashCubit.withTimings(
        auth,
        slowAfter: slowAfter,
        firstRetry: const Duration(milliseconds: 10),
        maxRetry: 2,
      );

  blocTest<SplashCubit, SplashState>(
    'đọc phiên xong → Ready',
    setUp: () => when(auth.restore).thenAnswer((_) async => const Ok(unit)),
    build: build,
    act: (c) => c.start(),
    expect: () => [isA<SplashReady>()],
    verify: (_) => verify(auth.restore).called(1),
  );

  blocTest<SplashCubit, SplashState>(
    'lỗi → tự thử lại, chờ gấp đôi mỗi lần, rồi Ready',
    setUp: () {
      var calls = 0;
      when(auth.restore).thenAnswer(
        (_) async =>
            ++calls <= 2 ? const Err(StorageFailure('x')) : const Ok(unit),
      );
    },
    build: build,
    act: (c) => c.start(),
    wait: const Duration(milliseconds: 100),
    expect: () => [
      isA<SplashRetrying>()
          .having((s) => s.attempt, 'attempt', 1)
          .having((s) => s.retryIn, 'retryIn', const Duration(milliseconds: 10))
          .having((s) => s.failure, 'failure', isA<StorageFailure>()),
      isA<SplashRetrying>()
          .having((s) => s.attempt, 'attempt', 2)
          .having(
            (s) => s.retryIn,
            'retryIn',
            const Duration(milliseconds: 20),
          ),
      isA<SplashReady>(),
    ],
    verify: (_) => verify(auth.restore).called(3),
  );

  blocTest<SplashCubit, SplashState>(
    'lỗi quá maxRetry lần → Failed, dừng tự thử',
    setUp: () =>
        when(auth.restore)
            .thenAnswer((_) async => const Err(StorageFailure('x'))),
    build: build,
    act: (c) => c.start(),
    wait: const Duration(milliseconds: 100),
    expect: () => [
      isA<SplashRetrying>(),
      isA<SplashRetrying>(),
      isA<SplashFailed>().having(
        (s) => s.failure,
        'failure',
        isA<StorageFailure>(),
      ),
    ],
    // 1 lần đầu + maxRetry (2) lần thử lại.
    verify: (_) => verify(auth.restore).called(3),
  );

  blocTest<SplashCubit, SplashState>(
    'Failed → retry() → Loading, chạy lại, Ready',
    setUp: () => when(auth.restore).thenAnswer((_) async => const Ok(unit)),
    build: build,
    seed: () => const SplashFailed(StorageFailure('x')),
    act: (c) => c.retry(),
    expect: () => [isA<SplashLoading>(), isA<SplashReady>()],
  );

  blocTest<SplashCubit, SplashState>(
    'retry() khi chưa Failed → không làm gì',
    build: build,
    act: (c) => c.retry(),
    expect: () => <SplashState>[],
    verify: (_) => verifyNever(auth.restore),
  );

  blocTest<SplashCubit, SplashState>(
    'chờ quá slowAfter → Slow (một lần), vẫn chờ tiếp tới khi xong',
    setUp: () => when(auth.restore).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 60));
      return const Ok(unit);
    }),
    build: () => build(slowAfter: const Duration(milliseconds: 20)),
    act: (c) => c.start(),
    wait: const Duration(milliseconds: 100),
    expect: () => [isA<SplashSlow>(), isA<SplashReady>()],
  );

  blocTest<SplashCubit, SplashState>(
    'gọi start() hai lần → chỉ chạy một lần',
    setUp: () => when(auth.restore).thenAnswer((_) async => const Ok(unit)),
    build: build,
    act: (c) async {
      await c.start();
      await c.start();
    },
    expect: () => [isA<SplashReady>()],
    verify: (_) => verify(auth.restore).called(1),
  );
}
