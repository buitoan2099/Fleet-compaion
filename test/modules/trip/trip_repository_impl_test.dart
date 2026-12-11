import 'dart:async';

import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/data/repositories/trip_repository_impl.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vehicle_link/vehicle_link.dart' as link;

class _MockClient extends Mock implements link.VehicleLinkClient;

link.TripStatus _native(
  link.TripState state, {
  String id = 't1',
  int lastSeq = 0,
  String? reason,
  int pausedMs = 0,
  int? interruptedAtMs,
}) => link.TripStatus(
  tripId: id,
  startedAtMs: 1000,
  lastSeq: lastSeq,
  state: state,
  pausedMs: pausedMs,
  reason: reason,
  interruptedAtMs: interruptedAtMs,
);

link.TrackPoint _p(int seq) =>
    link.TrackPoint(seq: seq, lat: 10, lng: 106, timestampMs: seq * 1000);

final _startedAt = DateTime.fromMillisecondsSinceEpoch(1000, isUtc: true);

const _settings = TripSettings(
  notificationTitle: 'Recording',
  notificationText: 'Trip in progress',
  stopLabel: 'Stop',
  interruptedTitle: 'Trip interrupted',
  interruptedText: 'Recording stopped',
);

void main() {
  late _MockClient client;
  late StreamController<link.TripStatus?> nativeStatus;
  late StreamController<link.TrackPoint> live;
  late TripRepositoryImpl repo;

  /// Journal giả: readTrackPoints trả điểm trong [journal] theo afterSeq / limit.
  late List<int> journal;

  setUpAll(() {
    registerFallbackValue(
      link.TripConfig(
        intervalMs: 0,
        distanceFilterM: 0,
        notificationTitle: '',
        notificationText: '',
        stopLabel: '',
        interruptedTitle: '',
        interruptedText: '',
      ),
    );
  });

  setUp(() async {
    client = _MockClient();
    nativeStatus = StreamController<link.TripStatus?>.broadcast();
    live = StreamController<link.TrackPoint>.broadcast();
    journal = [];
    when(() => client.tripStatusChanges).thenAnswer((_) => nativeStatus.stream);
    when(() => client.trackPoints).thenAnswer((_) => live.stream);
    when(() => client.currentTrip()).thenAnswer((_) async => null);
    when(
      () => client.readTrackPoints(
        any(),
        afterSeq: any(named: 'afterSeq'),
        limit: any(named: 'limit'),
      ),
    ).thenAnswer((inv) async {
      final after = inv.namedArguments[#afterSeq] as int;
      final limit = inv.namedArguments[#limit] as int;
      return journal.where((s) => s > after).take(limit).map(_p).toList();
    });
    repo = TripRepositoryImpl(client);
    await pumpEventQueue(); // refresh() lúc khởi tạo
  });

  tearDown(() async {
    await repo.dispose();
    await nativeStatus.close();
    await live.close();
  });

  group('trạng thái', () {
    test('khởi tạo hỏi native: chuyến đang ghi từ trước khi mở app', () async {
      when(
        () => client.currentTrip(),
      ).thenAnswer((_) async => _native(link.TripState.recording, lastSeq: 42));
      final r = TripRepositoryImpl(client);
      await pumpEventQueue();

      expect(
        r.current,
        TripStatus.recording(id: 't1', startedAt: _startedAt, lastSeq: 42),
      );
      await r.dispose();
    });

    test('interrupted map đúng lý do, lý do lạ → unknown', () async {
      final got = repo.watchStatus().skip(1).take(2).toList();
      nativeStatus
        ..add(_native(link.TripState.interrupted, reason: 'killed'))
        ..add(_native(link.TripState.interrupted, reason: 'weird'));

      expect(await got, [
        TripStatus.interrupted(
          id: 't1',
          startedAt: _startedAt,
          lastSeq: 0,
          reason: TripInterruptReason.killed,
        ),
        TripStatus.interrupted(
          id: 't1',
          startedAt: _startedAt,
          lastSeq: 0,
          reason: TripInterruptReason.unknown,
        ),
      ]);
    });

    test('map thời gian dừng + giờ dừng ghi', () async {
      final got = repo.watchStatus().skip(1).take(2).toList();
      nativeStatus
        ..add(
          _native(
            link.TripState.interrupted,
            reason: 'killed',
            pausedMs: 60000,
            interruptedAtMs: 5000,
          ),
        )
        ..add(_native(link.TripState.recording, pausedMs: 90000));

      final [interrupted, recording] = await got;
      expect(
        interrupted,
        TripStatus.interrupted(
          id: 't1',
          startedAt: _startedAt,
          lastSeq: 0,
          reason: TripInterruptReason.killed,
          paused: const Duration(minutes: 1),
          interruptedAt: DateTime.fromMillisecondsSinceEpoch(5000, isUtc: true),
        ),
      );
      expect(recording!.paused, const Duration(seconds: 90));
      // Đồng hồ đếm từ giờ bắt đầu + thời gian dừng.
      expect(
        recording.elapsedFrom,
        _startedAt.add(const Duration(seconds: 90)),
      );
    });

    test('watchStatus phát ngay trạng thái hiện tại', () async {
      expect(await repo.watchStatus().first, isNull);
    });

    test('start thành công → Ok(id), trạng thái recording', () async {
      when(() => client.startTrip(any())).thenAnswer((_) async => 't1');
      when(() => client.currentTrip())
          .thenAnswer((_) async => _native(link.TripState.recording));

      expect(await repo.start(_settings), const Ok('t1'));
      expect(repo.current, isA<TripRecording>());
      final config =
          verify(() => client.startTrip(captureAny())).captured.single
              as link.TripConfig;
      expect(config.intervalMs, 1000);
      expect(config.stopLabel, 'Stop');
      expect(config.interruptedTitle, 'Trip interrupted');
      expect(config.interruptedText, 'Recording stopped');
    });

    for (final (code, failure) in [
      ('PERMISSION_DENIED', isA<PermissionFailure>()),
      ('GPS_OFF', isA<LocationServiceOffFailure>()),
      ('TRIP_ACTIVE', isA<TripActiveFailure>()),
      ('START_FAILED', isA<NativeFailure>()),
    ]) {
      test('start lỗi $code → Failure tương ứng', () async {
        when(() => client.startTrip(any()))
            .thenAnswer((_) async => throw PlatformException(code: code));

        expect(
          await repo.start(_settings),
          isA<Err<String>>().having((e) => e.failure, 'failure', failure),
        );
        expect(repo.current, isNull);
      });
    }

    test('stop → trạng thái null', () async {
      nativeStatus.add(_native(link.TripState.recording));
      await pumpEventQueue();
      when(() => client.stopTrip()).thenAnswer((_) async {});

      expect(await repo.stop(), const Ok(unit));
      expect(repo.current, isNull);
    });
  });

  group('resume', () {
    test('thành công → hỏi lại native, trạng thái recording', () async {
      when(() => client.resumeTrip(any())).thenAnswer((_) async {});
      when(
        () => client.currentTrip(),
      ).thenAnswer((_) async => _native(link.TripState.recording, lastSeq: 5));

      expect(await repo.resume(_settings), const Ok(unit));
      expect(repo.current, isA<TripRecording>());
      verify(() => client.resumeTrip(any())).called(1);
    });

    test('thiếu quyền → PermissionFailure, vẫn gián đoạn', () async {
      when(() => client.resumeTrip(any())).thenAnswer(
        (_) async => throw PlatformException(code: 'PERMISSION_DENIED'),
      );
      when(() => client.currentTrip()).thenAnswer(
        (_) async => _native(link.TripState.interrupted, reason: 'permission'),
      );

      final result = await repo.resume(_settings);

      expect(result, isA<Err<Unit>>());
      expect((result as Err).failure, isA<PermissionFailure>());
      expect(repo.current, isA<TripInterrupted>());
    });
  });

  group('consumeOpenRequest', () {
    test('trả giá trị native', () async {
      when(client.consumeOpenTripRequest).thenAnswer((_) async => true);

      expect(await repo.consumeOpenRequest(), const Ok(true));
    });

    test('lỗi native → Err, không ném', () async {
      when(
        client.consumeOpenTripRequest,
      ).thenAnswer((_) async => throw PlatformException(code: 'channel-error'));

      expect(await repo.consumeOpenRequest(), isA<Err<bool>>());
    });
  });

  group('watchTrack – ghép journal + live, không trùng, không thiếu', () {
    List<int> seqs(List<TrackPoint> points) => [for (final p in points) p.seq];

    test('đọc journal trước, nối điểm live liền mạch', () async {
      journal = [1, 2, 3];
      final emissions = <List<int>>[];
      final sub = repo.watchTrack('t1').listen((l) => emissions.add(seqs(l)));
      await pumpEventQueue();

      live.add(_p(4));
      await pumpEventQueue();

      expect(emissions, [
        [1, 2, 3],
        [1, 2, 3, 4],
      ]);
      await sub.cancel();
    });

    test('live 1,2,5 → bù 3,4 từ journal, đúng thứ tự', () async {
      final emissions = <List<int>>[];
      final sub = repo.watchTrack('t1').listen((l) => emissions.add(seqs(l)));
      await pumpEventQueue();

      journal = [1, 2];
      live
        ..add(_p(1))
        ..add(_p(2));
      await pumpEventQueue();
      journal = [1, 2, 3, 4, 5]; // 3, 4 rơi trên EventChannel
      live.add(_p(5));
      await pumpEventQueue();

      expect(emissions.last, [1, 2, 3, 4, 5]);
      await sub.cancel();
    });

    test('điểm live trùng với điểm đã đọc → bỏ', () async {
      journal = [1, 2, 3];
      final emissions = <List<int>>[];
      final sub = repo.watchTrack('t1').listen((l) => emissions.add(seqs(l)));
      live
        ..add(_p(2)) // đến trong lúc đang đọc journal
        ..add(_p(3));
      await pumpEventQueue();

      expect(emissions.last, [1, 2, 3]);
      expect(emissions.every((l) => l.toSet().length == l.length), isTrue);
      await sub.cancel();
    });

    test('đọc nhiều trang khi journal dài hơn một trang', () async {
      journal = [for (var i = 1; i <= 2500; i++) i];

      final first = await repo.watchTrack('t1').first;

      expect(first.length, 2500);
      expect(first.last.seq, 2500);
    });

    test('đọc journal lỗi → addError(Failure), điểm sau thử lại', () async {
      var fail = true;
      when(
        () => client.readTrackPoints(
          any(),
          afterSeq: any(named: 'afterSeq'),
          limit: any(named: 'limit'),
        ),
      ).thenAnswer((inv) async {
        if (fail) throw PlatformException(code: 'IO');
        final after = inv.namedArguments[#afterSeq] as int;
        return journal.where((s) => s > after).map(_p).toList();
      });
      final errors = <Object>[];
      final emissions = <List<int>>[];
      final sub = repo
          .watchTrack('t1')
          .listen((l) => emissions.add(seqs(l)), onError: errors.add);
      await pumpEventQueue();
      expect(errors.single, isA<NativeFailure>());

      fail = false;
      journal = [1, 2, 3];
      live.add(_p(3));
      await pumpEventQueue();

      expect(emissions.last, [1, 2, 3]);
      await sub.cancel();
    });
  });
}
