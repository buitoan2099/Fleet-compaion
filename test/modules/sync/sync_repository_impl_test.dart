import 'dart:async';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/native.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/sync/data/repositories/sync_repository_impl.dart';
import 'package:fleet_companion/modules/sync/sync.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTripSync extends Mock implements TripSyncRepository;

/// jitter = 0.8 + 0.5 * 0.4 = 1.0 → backoff đúng 2^n giây.
class _MidRandom implements Random {
  @override
  double nextDouble() => 0.5;

  @override
  bool nextBool() => false;

  @override
  int nextInt(int max) => 0;
}

void main() {
  late AppDatabase db;
  late _MockTripSync trips;
  late StreamController<List<ConnectivityResult>> network;
  late StreamController<void> changes;
  late DateTime now;
  late SyncRepositoryImpl sync;

  /// Số bước còn lại của mỗi chuyến; uploadStep trừ dần.
  late Map<String, int> steps;
  Failure? failWith;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    trips = _MockTripSync();
    network = StreamController.broadcast();
    changes = StreamController.broadcast();
    now = DateTime.utc(2026, 12, 9, 8);
    steps = {};
    failWith = null;

    when(() => trips.changes).thenAnswer((_) => changes.stream);
    when(() => trips.pendingUploads()).thenAnswer(
      (_) async => Ok([
        for (final e in steps.entries)
          if (e.value > 0) e.key,
      ]),
    );
    when(() => trips.uploadStep(any())).thenAnswer((inv) async {
      final failure = failWith;
      if (failure != null) return Err(failure);
      final id = inv.positionalArguments.first as String;
      steps[id] = steps[id]! - 1;
      return Ok(steps[id]! > 0);
    });

    sync = SyncRepositoryImpl.withOptions(
      db,
      trips,
      network.stream,
      now: () => now,
      random: _MidRandom(),
    );
  });

  tearDown(() async {
    await sync.dispose();
    await network.close();
    await changes.close();
    await db.close();
  });

  Future<SyncJobRow?> job(String key) => (db.select(
    db.syncJobs,
  )..where((j) => j.key.equals(key))).getSingleOrNull();

  test('gửi hết từng bước; xong thì pending = 0', () async {
    steps = {'a': 3, 'b': 1};

    await sync.syncNow();

    verify(() => trips.uploadStep('a')).called(3);
    verify(() => trips.uploadStep('b')).called(1);
    expect(await sync.watchStatus().first, const SyncStatus());
  });

  test('lỗi tạm → ghi sổ, chờ backoff; chưa tới hạn thì bỏ qua', () async {
    steps = {'a': 1};
    failWith = const NoInternetFailure();

    await sync.syncNow();
    final j = (await job('trip:a'))!;
    expect(j.attempts, 1);
    expect(j.failed, isFalse);
    expect(
      j.nextAttemptAtMs,
      now.add(const Duration(seconds: 2)).millisecondsSinceEpoch,
    );

    failWith = null;
    await sync.syncNow(); // chưa tới hạn
    verify(() => trips.uploadStep('a')).called(1);

    now = now.add(const Duration(seconds: 3));
    await sync.syncNow();
    verify(() => trips.uploadStep('a')).called(1);
    expect(await job('trip:a'), isNull); // xong → xoá sổ
  });

  test('401 (chờ đăng nhập lại) cũng là lỗi tạm', () async {
    steps = {'a': 1};
    failWith = const UnauthorizedFailure();

    await sync.syncNow();

    expect((await job('trip:a'))!.failed, isFalse);
  });

  test(
    'lỗi 4xx → failed, không tự thử lại kể cả force; retryFailed thì thử',
    () async {
      steps = {'a': 1};
      failWith = const RequestFailure(400);

      await sync.syncNow();
      expect((await job('trip:a'))!.failed, isTrue);
      expect((await sync.watchStatus().first).failed, 1);

      failWith = null;
      await sync.syncNow(force: true);
      verify(() => trips.uploadStep('a')).called(1);

      await sync.retryFailed();
      verify(() => trips.uploadStep('a')).called(1);
      expect((await sync.watchStatus().first).pending, 0);
    },
  );

  test('mạng có lại → bỏ thời gian chờ, gửi ngay', () async {
    steps = {'a': 1};
    failWith = const TimeoutFailure();
    sync.start();
    await pumpEventQueue();
    clearInteractions(trips);

    failWith = null;
    network.add([ConnectivityResult.wifi]);
    await pumpEventQueue();
    await sync.syncNow();

    verify(() => trips.uploadStep('a')).called(1);
    expect(steps['a'], 0);
  });

  test('mất mạng (none) không kích hoạt', () async {
    sync.start();
    await pumpEventQueue();
    clearInteractions(trips);

    network.add([ConnectivityResult.none]);
    await pumpEventQueue();

    verifyNever(() => trips.pendingUploads());
  });

  test('có dữ liệu mới → chạy một lượt', () async {
    sync.start();
    await pumpEventQueue();
    steps = {'a': 1};

    changes.add(null);
    await pumpEventQueue();
    await sync.syncNow();

    expect(steps['a'], 0);
  });

  test('backoff 2^n giây, tối đa 5 phút', () {
    expect(sync.backoff(1), const Duration(seconds: 2));
    expect(sync.backoff(4), const Duration(seconds: 16));
    expect(sync.backoff(30), const Duration(minutes: 5));
  });
}
