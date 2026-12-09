import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/onboarding/bloc/location_permission_cubit.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements LocationRepository;

LocationPermission _perm(LocationAccess access, {bool service = true}) =>
    LocationPermission(access: access, precise: true, serviceEnabled: service);

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    when(() => repo.openAppSettings()).thenAnswer((_) async => const Ok(unit));
  });

  group('trạng thái các bước', () {
    for (final (access, asked, step1, step2) in [
      (
        LocationAccess.denied,
        false,
        PermissionStepStatus.current,
        PermissionStepStatus.pending,
      ),
      (
        LocationAccess.deniedForever,
        false,
        PermissionStepStatus.denied,
        PermissionStepStatus.pending,
      ),
      (
        LocationAccess.whenInUse,
        false,
        PermissionStepStatus.done,
        PermissionStepStatus.current,
      ),
      (
        LocationAccess.whenInUse,
        true,
        PermissionStepStatus.done,
        PermissionStepStatus.denied,
      ),
      (
        LocationAccess.always,
        false,
        PermissionStepStatus.done,
        PermissionStepStatus.done,
      ),
    ]) {
      test('$access (đã xin nền: $asked) → $step1 / $step2', () {
        final s = LocationPermissionState(
          permission: _perm(access),
          backgroundAsked: asked,
        );
        expect(s.whenInUseStep, step1);
        expect(s.alwaysStep, step2);
        expect(s.needsSettings, access == LocationAccess.deniedForever);
      });
    }
  });

  blocTest<LocationPermissionCubit, LocationPermissionState>(
    'check → lưu quyền',
    build: () {
      when(() => repo.check())
          .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
      return LocationPermissionCubit(repo);
    },
    act: (c) => c.check(),
    expect: () => [
      LocationPermissionState(permission: _perm(LocationAccess.whenInUse)),
    ],
  );

  test('next ở bước 1 → xin "khi dùng app", chưa xong', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
    when(() => repo.request(background: false))
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    final cubit = LocationPermissionCubit(repo);
    await cubit.check();

    expect(await cubit.next(), isFalse);
    expect(cubit.state.alwaysStep, PermissionStepStatus.current);
    await cubit.close();
  });

  test('next ở bước 2, được "luôn cho phép" → xong', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    when(() => repo.request(background: true))
        .thenAnswer((_) async => Ok(_perm(LocationAccess.always)));
    final cubit = LocationPermissionCubit(repo);
    await cubit.check();

    expect(await cubit.next(), isTrue);
    await cubit.close();
  });

  test('bước 2 bị từ chối → bước 2 denied; bấm tiếp → xong (vẫn ghi được khi mở app)', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    when(() => repo.request(background: true))
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    final cubit = LocationPermissionCubit(repo);
    await cubit.check();

    expect(await cubit.next(), isFalse);
    expect(cubit.state.alwaysStep, PermissionStepStatus.denied);
    expect(await cubit.next(), isTrue);
    verify(() => repo.request(background: true)).called(1);
    await cubit.close();
  });

  test('deniedForever → next không gọi hộp thoại', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.deniedForever)));
    final cubit = LocationPermissionCubit(repo);
    await cubit.check();

    expect(await cubit.next(), isFalse);
    verifyNever(() => repo.request(background: any(named: 'background')));
    await cubit.close();
  });

  group('Android: "bị chặn" chỉ biết sau khi hỏi', () {
    test(
      'request → deniedForever; check lúc resume (denied) vẫn giữ',
      () async {
        when(() => repo.check())
            .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
        when(() => repo.request(background: false))
            .thenAnswer((_) async => Ok(_perm(LocationAccess.deniedForever)));
        final cubit = LocationPermissionCubit(repo);
        await cubit.check();

        await cubit.next();
        expect(cubit.state.needsSettings, isTrue);
        await cubit.check(); // hộp thoại đóng → resume
        expect(cubit.state.needsSettings, isTrue);
        await cubit.close();
      },
    );

    test(
      'mở Cài đặt rồi quay lại (vd đổi sang "Luôn hỏi") → hỏi lại được',
      () async {
        when(() => repo.check())
            .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
        when(() => repo.request(background: false))
            .thenAnswer((_) async => Ok(_perm(LocationAccess.deniedForever)));
        final cubit = LocationPermissionCubit(repo);
        await cubit.check();
        await cubit.next();

        await cubit.openSettings();
        await cubit.check();
        expect(cubit.state.needsSettings, isFalse);
        expect(cubit.state.whenInUseStep, PermissionStepStatus.current);

        await cubit.next();
        verify(() => repo.request(background: false)).called(2);
        await cubit.close();
      },
    );

    test('request → denied (còn hỏi được) → không giữ gì', () async {
      when(() => repo.check())
          .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
      when(() => repo.request(background: false))
          .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
      final cubit = LocationPermissionCubit(repo);
      await cubit.check();
      await cubit.next();
      await cubit.check();

      expect(cubit.state.needsSettings, isFalse);
      await cubit.close();
    });
  });

  blocTest<LocationPermissionCubit, LocationPermissionState>(
    'check lỗi → giữ failure',
    build: () {
      when(() => repo.check())
          .thenAnswer((_) async => const Err(NativeFailure('channel-error')));
      return LocationPermissionCubit(repo);
    },
    act: (c) => c.check(),
    expect: () => [
      isA<LocationPermissionState>().having(
        (s) => s.failure,
        'failure',
        isA<NativeFailure>(),
      ),
    ],
  );
}
