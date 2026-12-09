import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/onboarding/bloc/location_permission_cubit.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements LocationRepository;

class _MockNotifications extends Mock
    implements NotificationPermissionRepository;

LocationPermission _perm(LocationAccess access, {bool service = true}) =>
    LocationPermission(access: access, precise: true, serviceEnabled: service);

void main() {
  late _MockRepo repo;
  late _MockNotifications notifications;

  setUp(() {
    repo = _MockRepo();
    notifications = _MockNotifications();
    when(() => notifications.neededForTripRecording).thenReturn(true);
    // Mặc định đã có quyền thông báo → các test vị trí không bị bước 3 chen vào.
    when(() => notifications.check())
        .thenAnswer((_) async => const Ok(NotificationAccess.granted));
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
      return LocationPermissionCubit(repo, notifications);
    },
    act: (c) => c.check(),
    expect: () => [
      const LocationPermissionState(notification: NotificationAccess.granted),
      LocationPermissionState(
        permission: _perm(LocationAccess.whenInUse),
        notification: NotificationAccess.granted,
      ),
    ],
  );

  test('next ở bước 1 → xin "khi dùng app", chưa xong', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.denied)));
    when(() => repo.request(background: false))
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    final cubit = LocationPermissionCubit(repo, notifications);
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
    final cubit = LocationPermissionCubit(repo, notifications);
    await cubit.check();

    expect(await cubit.next(), isTrue);
    await cubit.close();
  });

  test('bước 2 bị từ chối → bước 2 denied; bấm tiếp → xong (vẫn ghi được khi mở app)', () async {
    when(() => repo.check())
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    when(() => repo.request(background: true))
        .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
    final cubit = LocationPermissionCubit(repo, notifications);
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
    final cubit = LocationPermissionCubit(repo, notifications);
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
        final cubit = LocationPermissionCubit(repo, notifications);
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
        final cubit = LocationPermissionCubit(repo, notifications);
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
      final cubit = LocationPermissionCubit(repo, notifications);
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
      return LocationPermissionCubit(repo, notifications);
    },
    act: (c) => c.check(),
    expect: () => [
      const LocationPermissionState(notification: NotificationAccess.granted),
      isA<LocationPermissionState>().having(
        (s) => s.failure,
        'failure',
        isA<NativeFailure>(),
      ),
    ],
  );

  group('bước 3 – quyền thông báo', () {
    for (final (access, bgAsked, notification, asked, step) in [
      (
        LocationAccess.denied,
        false,
        NotificationAccess.denied,
        false,
        PermissionStepStatus.pending,
      ),
      (
        LocationAccess.whenInUse,
        false,
        NotificationAccess.denied,
        false,
        PermissionStepStatus.pending,
      ),
      (
        LocationAccess.whenInUse,
        true,
        NotificationAccess.denied,
        false,
        PermissionStepStatus.current,
      ),
      (
        LocationAccess.always,
        false,
        NotificationAccess.denied,
        false,
        PermissionStepStatus.current,
      ),
      (
        LocationAccess.always,
        false,
        NotificationAccess.denied,
        true,
        PermissionStepStatus.denied,
      ),
      (
        LocationAccess.always,
        false,
        NotificationAccess.deniedForever,
        false,
        PermissionStepStatus.denied,
      ),
      (
        LocationAccess.denied,
        false,
        NotificationAccess.granted,
        false,
        PermissionStepStatus.done,
      ),
    ]) {
      test(
        '$access (nền: $bgAsked) + $notification (đã hỏi: $asked) → $step',
        () {
          final s = LocationPermissionState(
            permission: _perm(access),
            backgroundAsked: bgAsked,
            notification: notification,
            notificationAsked: asked,
          );
          expect(s.notificationStep, step);
        },
      );
    }

    test('được "luôn cho phép" → ở lại bước 3; bấm tiếp → hỏi 1 lần, từ chối vẫn xong', () async {
      when(() => notifications.check())
          .thenAnswer((_) async => const Ok(NotificationAccess.denied));
      when(() => notifications.request())
          .thenAnswer((_) async => const Ok(NotificationAccess.denied));
      when(() => repo.check())
          .thenAnswer((_) async => Ok(_perm(LocationAccess.whenInUse)));
      when(() => repo.request(background: true))
          .thenAnswer((_) async => Ok(_perm(LocationAccess.always)));
      final cubit = LocationPermissionCubit(repo, notifications);
      await cubit.check();

      expect(await cubit.next(), isFalse); // vừa xin nền, chưa hỏi thông báo
      expect(cubit.state.notificationStep, PermissionStepStatus.current);
      verifyNever(() => notifications.request());

      expect(await cubit.next(), isTrue);
      expect(cubit.state.notificationStep, PermissionStepStatus.denied);
      expect(await cubit.next(), isTrue);
      verify(() => notifications.request()).called(1);
      await cubit.close();
    });

    test(
      'đã có "luôn cho phép" sẵn → bấm tiếp hỏi thông báo, được → xong',
      () async {
        when(() => notifications.check())
            .thenAnswer((_) async => const Ok(NotificationAccess.denied));
        when(() => notifications.request())
            .thenAnswer((_) async => const Ok(NotificationAccess.granted));
        when(() => repo.check())
            .thenAnswer((_) async => Ok(_perm(LocationAccess.always)));
        final cubit = LocationPermissionCubit(repo, notifications);
        await cubit.check();

        expect(await cubit.next(), isTrue);
        expect(cubit.state.notificationStep, PermissionStepStatus.done);
        verifyNever(() => repo.request(background: any(named: 'background')));
        await cubit.close();
      },
    );

    test('bị chặn (deniedForever) → không hỏi, xong luôn', () async {
      when(() => notifications.check())
          .thenAnswer((_) async => const Ok(NotificationAccess.deniedForever));
      when(() => repo.check())
          .thenAnswer((_) async => Ok(_perm(LocationAccess.always)));
      final cubit = LocationPermissionCubit(repo, notifications);
      await cubit.check();

      expect(await cubit.next(), isTrue);
      verifyNever(() => notifications.request());
      await cubit.close();
    });
  });

  test(
    'iOS: không đọc / không hỏi quyền thông báo, xong ngay sau vị trí',
    () async {
      when(() => notifications.neededForTripRecording).thenReturn(false);
      when(() => repo.check())
          .thenAnswer((_) async => Ok(_perm(LocationAccess.always)));
      final cubit = LocationPermissionCubit(repo, notifications);
      await cubit.check();

      expect(cubit.state.notificationStepEnabled, isFalse);
      expect(await cubit.next(), isTrue);
      verifyNever(() => notifications.check());
      verifyNever(() => notifications.request());
      await cubit.close();
    },
  );
}
