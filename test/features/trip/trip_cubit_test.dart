import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/modules/location/location.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrips extends Mock implements TripRepository;

class _MockLocation extends Mock implements LocationRepository;

class _MockNotifications extends Mock
    implements NotificationPermissionRepository;

final _t0 = DateTime.utc(2026, 12, 9, 8);
final _recording = TripStatus.recording(id: 't1', startedAt: _t0, lastSeq: 0);

TrackPoint _p(int seq) => TrackPoint(
  seq: seq,
  lat: 10 + seq * 0.001,
  lng: 106,
  recordedAt: _t0.add(Duration(seconds: seq * 10)),
);

void main() {
  late _MockTrips trips;
  late _MockLocation location;
  late _MockNotifications notifications;
  late StreamController<TripStatus?> status;
  late StreamController<List<TrackPoint>> track;

  setUp(() {
    trips = _MockTrips();
    location = _MockLocation();
    notifications = _MockNotifications();
    when(() => notifications.neededForTripRecording).thenReturn(true);
    status = StreamController<TripStatus?>.broadcast();
    track = StreamController<List<TrackPoint>>.broadcast();
    when(() => trips.current).thenReturn(null);
    when(() => trips.watchStatus()).thenAnswer((_) => status.stream);
    when(() => trips.watchTrack(any())).thenAnswer((_) => track.stream);
    when(() => trips.refresh()).thenAnswer((_) async => const Ok(null));
  });

  tearDown(() async {
    await status.close();
    await track.close();
  });

  test('state đầu lấy từ repository.current', () async {
    when(() => trips.current).thenReturn(_recording);
    final cubit = TripCubit(trips, location, notifications);
    expect(cubit.state.status, _recording);
    await cubit.close();
  });

  test('có chuyến → nghe lộ trình, tính số liệu', () async {
    final cubit = TripCubit(trips, location, notifications);
    status.add(_recording);
    await pumpEventQueue();
    track.add([_p(1), _p(2)]);
    await pumpEventQueue();

    verify(() => trips.watchTrack('t1')).called(1);
    expect(cubit.state.points, [_p(1), _p(2)]);
    expect(cubit.state.metrics.distanceM, closeTo(111.2, 1));
    await cubit.close();
  });

  test(
    'cùng chuyến đổi trạng thái (interrupted) → không mở lại lộ trình',
    () async {
      final cubit = TripCubit(trips, location, notifications);
      status.add(_recording);
      await pumpEventQueue();
      status.add(
        TripStatus.interrupted(
          id: 't1',
          startedAt: _t0,
          lastSeq: 2,
          reason: TripInterruptReason.killed,
        ),
      );
      await pumpEventQueue();

      verify(() => trips.watchTrack('t1')).called(1);
      expect(cubit.state.status, isA<TripInterrupted>());
      await cubit.close();
    },
  );

  test('hết chuyến → xoá lộ trình', () async {
    final cubit = TripCubit(trips, location, notifications);
    status.add(_recording);
    await pumpEventQueue();
    track.add([_p(1)]);
    await pumpEventQueue();
    status.add(null);
    await pumpEventQueue();

    expect(cubit.state.status, isNull);
    expect(cubit.state.points, isEmpty);
    expect(cubit.state.metrics, const TrackMetrics());
    await cubit.close();
  });

  test('lộ trình lỗi → trackFailure, lần sau thành công thì xoá', () async {
    final cubit = TripCubit(trips, location, notifications);
    status.add(_recording);
    await pumpEventQueue();
    track.addError(const NativeFailure('IO'));
    await pumpEventQueue();
    expect(cubit.state.trackFailure, isA<NativeFailure>());

    track.add([_p(1)]);
    await pumpEventQueue();
    expect(cubit.state.trackFailure, isNull);
    await cubit.close();
  });

  group('hasLocationPermission', () {
    for (final (result, expected) in [
      (
        const Ok(
          LocationPermission(
            access: LocationAccess.whenInUse,
            precise: true,
            serviceEnabled: true,
          ),
        ),
        true,
      ),
      (
        const Ok(
          LocationPermission(
            access: LocationAccess.denied,
            precise: false,
            serviceEnabled: true,
          ),
        ),
        false,
      ),
      (const Err<LocationPermission>(NativeFailure('x')), false),
    ]) {
      test('$result → $expected', () async {
        when(() => location.check()).thenAnswer((_) async => result);
        final cubit = TripCubit(trips, location, notifications);
        expect(await cubit.hasLocationPermission(), expected);
        await cubit.close();
      });
    }
  });

  test('start / resume / stop / refresh gọi repository', () async {
    const settings = TripSettings(
      notificationTitle: 'a',
      notificationText: 'b',
      stopLabel: 'c',
      interruptedTitle: 'd',
      interruptedText: 'e',
    );
    when(() => trips.start(settings)).thenAnswer((_) async => const Ok('t1'));
    when(() => trips.stop()).thenAnswer((_) async => const Ok(unit));
    when(() => trips.resume(settings)).thenAnswer((_) async => const Ok(unit));
    final cubit = TripCubit(trips, location, notifications);

    expect(await cubit.start(settings), const Ok('t1'));
    expect(await cubit.resume(settings), const Ok(unit));
    expect(await cubit.stop(), const Ok(unit));
    await cubit.refresh();
    verify(() => trips.refresh()).called(1);
    await cubit.close();
  });

  group('askNotificationsIfNeeded', () {
    test('iOS (không cần cho ghi chuyến) → không đọc, không hỏi', () async {
      when(() => notifications.neededForTripRecording).thenReturn(false);
      final cubit = TripCubit(trips, location, notifications);

      await cubit.askNotificationsIfNeeded();
      verifyNever(() => notifications.check());
      verifyNever(() => notifications.request());
      await cubit.close();
    });

    test('còn hỏi được (denied) → hỏi', () async {
      when(() => notifications.check())
          .thenAnswer((_) async => const Ok(NotificationAccess.denied));
      when(() => notifications.request())
          .thenAnswer((_) async => const Ok(NotificationAccess.granted));
      final cubit = TripCubit(trips, location, notifications);

      await cubit.askNotificationsIfNeeded();
      verify(() => notifications.request()).called(1);
      await cubit.close();
    });

    for (final access in [
      NotificationAccess.granted,
      NotificationAccess.deniedForever,
    ]) {
      test('$access → không hỏi', () async {
        when(() => notifications.check()).thenAnswer((_) async => Ok(access));
        final cubit = TripCubit(trips, location, notifications);

        await cubit.askNotificationsIfNeeded();
        verifyNever(() => notifications.request());
        await cubit.close();
      });
    }
  });
}
