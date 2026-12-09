import 'dart:async';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drift/drift.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/sync/domain/entities/sync_status.dart';
import 'package:fleet_companion/modules/sync/domain/repositories/sync_repository.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Bộ đồng bộ: mỗi lúc chỉ một lượt; mỗi mục gửi từng bước tới hết hoặc tới
/// lỗi đầu tiên.
///
/// - Lỗi tạm (`isRetryable`, 401 – chờ đăng nhập lại): thử lại sau
///   `min(2^attempts, 300)` giây ± 20% (nhiều máy không dội server cùng lúc).
/// - Lỗi 4xx khác: `failed`, không tự thử lại (gửi lại y hệt cũng vô ích).
/// - Mạng có lại → bỏ thời gian chờ, chạy ngay.
///
/// Gửi lại an toàn vì mọi bước đều idempotent ở phía nguồn dữ liệu.
@LazySingleton(as: SyncRepository)
class SyncRepositoryImpl implements SyncRepository {
  SyncRepositoryImpl(
    AppDatabase db,
    TripSyncRepository trips,
    Connectivity connectivity,
  ) : this.withOptions(db, trips, connectivity.onConnectivityChanged);

  @visibleForTesting
  SyncRepositoryImpl.withOptions(
    this._db,
    this._trips,
    this._connectivity, {
    DateTime Function()? now,
    Random? random,
  }) : _now = now ?? DateTime.now,
       _random = random ?? Random();

  final AppDatabase _db;
  final TripSyncRepository _trips;
  final Stream<List<ConnectivityResult>> _connectivity;
  final DateTime Function() _now;
  final Random _random;

  static const maxBackoff = Duration(minutes: 5);

  final _statusController = StreamController<SyncStatus>.broadcast();
  SyncStatus _status = const SyncStatus();
  final _subs = <StreamSubscription<void>>[];
  Timer? _retryTimer;
  Future<void>? _running;
  bool _again = false;
  bool _started = false;

  @override
  Stream<SyncStatus> watchStatus() => Stream.multi((controller) {
    controller.add(_status);
    final sub = _statusController.stream.listen(
      controller.add,
      onError: controller.addError,
      onDone: controller.close,
    );
    controller.onCancel = sub.cancel;
  });

  @override
  void start() {
    if (_started) return;
    _started = true;
    _subs
      ..add(
        _connectivity.listen((results) {
          if (results.any((r) => r != ConnectivityResult.none)) {
            unawaited(syncNow(force: true));
          }
        }),
      )
      ..add(_trips.changes.listen((_) => unawaited(syncNow())));
    unawaited(syncNow());
  }

  @override
  Future<void> syncNow({bool force = false}) async {
    if (force) {
      await guardDatabase(
        () => (_db.update(_db.syncJobs)..where((j) => j.failed.equals(false)))
            .write(const SyncJobsCompanion(nextAttemptAtMs: Value(0))),
      );
    }
    final running = _running;
    if (running != null) {
      _again = true; // đang chạy → chạy thêm một lượt sau khi xong
      return await running;
    }
    final run = _loop();
    _running = run;
    try {
      await run;
    } finally {
      _running = null;
    }
  }

  @override
  Future<void> retryFailed() async {
    await guardDatabase(
      () =>
          (_db.update(_db.syncJobs)..where((j) => j.failed.equals(true))).write(
            const SyncJobsCompanion(
              failed: Value(false),
              attempts: Value(0),
              nextAttemptAtMs: Value(0),
            ),
          ),
    );
    await syncNow();
  }

  Future<void> _loop() async {
    _emit(_status.copyWith(running: true));
    Failure? lastFailure;
    do {
      _again = false;
      final result = await guardDatabase(_pass);
      lastFailure = switch (result) {
        Ok(:final value) => value,
        Err(:final failure) => failure,
      };
    } while (_again);
    final summary = await guardDatabase(_summary);
    _emit(
      (summary.valueOrNull ?? _status).copyWith(
        running: false,
        lastFailure: lastFailure,
      ),
    );
    await _scheduleRetry();
  }

  /// Một lượt qua mọi mục đang chờ. Trả lỗi gần nhất (nếu có).
  Future<Failure?> _pass() async {
    final pending = await _trips.pendingUploads();
    if (pending case Err(:final failure)) return failure;
    Failure? lastFailure;
    for (final id in pending.valueOrNull!) {
      final key = 'trip:$id';
      final job = await _job(key);
      if (job != null &&
          (job.failed || job.nextAttemptAtMs > _now().millisecondsSinceEpoch)) {
        continue;
      }
      lastFailure =
          await _drain(key, job, () => _trips.uploadStep(id)) ?? lastFailure;
    }
    return lastFailure;
  }

  /// Gửi từng bước tới khi hết việc hoặc gặp lỗi.
  Future<Failure?> _drain(
    String key,
    SyncJobRow? job,
    Future<Result<bool>> Function() step,
  ) async {
    var current = job;
    while (true) {
      switch (await step()) {
        case Ok(value: final more):
          if (current != null) {
            await (_db.delete(
              _db.syncJobs,
            )..where((j) => j.key.equals(key))).go();
            current = null;
          }
          if (!more) return null;
        case Err(:final failure):
          await _recordFailure(key, current, failure);
          return failure;
      }
    }
  }

  Future<void> _recordFailure(
    String key,
    SyncJobRow? job,
    Failure failure,
  ) async {
    final attempts = (job?.attempts ?? 0) + 1;
    final retry = failure.isRetryable || failure is UnauthorizedFailure;
    await _db
        .into(_db.syncJobs)
        .insertOnConflictUpdate(
          SyncJobsCompanion.insert(
            key: key,
            attempts: Value(attempts),
            nextAttemptAtMs: Value(
              _now().add(backoff(attempts)).millisecondsSinceEpoch,
            ),
            lastError: Value('$failure'),
            failed: Value(!retry),
          ),
        );
  }

  /// `2^attempts` giây (lần 1 = 2 s), tối đa [maxBackoff], ± 20%.
  @visibleForTesting
  Duration backoff(int attempts) {
    final base = min(
      pow(2, min(attempts, 20)).toInt() * 1000,
      maxBackoff.inMilliseconds,
    );
    final jitter = 0.8 + _random.nextDouble() * 0.4;
    return Duration(milliseconds: (base * jitter).round());
  }

  Future<SyncJobRow?> _job(String key) => (_db.select(
    _db.syncJobs,
  )..where((j) => j.key.equals(key))).getSingleOrNull();

  Future<SyncStatus> _summary() async {
    final pending = (await _trips.pendingUploads()).valueOrNull ?? const [];
    final keys = {for (final id in pending) 'trip:$id'};
    final jobs = await _db.select(_db.syncJobs).get();
    // Mục đã xong thì bỏ sổ thử lại cũ.
    final stale = [
      for (final j in jobs)
        if (!keys.contains(j.key)) j.key,
    ];
    if (stale.isNotEmpty) {
      await (_db.delete(_db.syncJobs)..where((j) => j.key.isIn(stale))).go();
    }
    return _status.copyWith(
      pending: pending.length,
      failed: jobs.where((j) => j.failed && keys.contains(j.key)).length,
    );
  }

  /// Hẹn lượt sau ở thời điểm thử lại sớm nhất.
  Future<void> _scheduleRetry() async {
    _retryTimer?.cancel();
    final jobs = await guardDatabase(
      () => (_db.select(
        _db.syncJobs,
      )..where((j) => j.failed.equals(false))).get(),
    );
    final next = jobs.valueOrNull
        ?.map((j) => j.nextAttemptAtMs)
        .fold<int?>(null, (a, b) => a == null ? b : min(a, b));
    if (next == null) return;
    final wait = Duration(
      milliseconds: max(0, next - _now().millisecondsSinceEpoch),
    );
    _retryTimer = Timer(wait, () => unawaited(syncNow()));
  }

  void _emit(SyncStatus status) {
    if (status == _status) return;
    _status = status;
    _statusController.add(status);
  }

  /// Singleton sống cả app nên app không gọi; test gọi để dọn.
  @visibleForTesting
  Future<void> dispose() async {
    _retryTimer?.cancel();
    for (final s in _subs) {
      await s.cancel();
    }
    await _running;
    await _statusController.close();
  }
}
