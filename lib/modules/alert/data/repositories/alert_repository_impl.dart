import 'dart:async';

import 'package:drift/drift.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/alert/data/mappers/alert_row_mappers.dart';
import 'package:fleet_companion/modules/alert/domain/entities/alert.dart';
import 'package:fleet_companion/modules/alert/domain/repositories/alert_repository.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

@LazySingleton(as: AlertRepository)
class AlertRepositoryImpl implements AlertRepository {
  AlertRepositoryImpl(AppDatabase db) : this.withOptions(db);

  @visibleForTesting
  AlertRepositoryImpl.withOptions(
    this._db, {
    DateTime Function()? now,
    String Function()? newId,
  }) : _now = now ?? DateTime.now,
       _newId = newId ?? const Uuid().v4;

  final AppDatabase _db;
  final DateTime Function() _now;
  final String Function() _newId;

  @override
  Stream<List<Alert>> watchAlerts({int limit = 200}) {
    final query = _db.select(_db.alerts)
      ..orderBy([(a) => OrderingTerm.desc(a.occurredAtMs)])
      ..limit(limit);
    return query
        .watch()
        .map((rows) => [for (final r in rows) ?r.toEntity()])
        .transform(_storageErrors());
  }

  @override
  Stream<int> watchUnreadCount() {
    final count = _db.alerts.id.count();
    final query = _db.selectOnly(_db.alerts)
      ..addColumns([count])
      ..where(_db.alerts.read.equals(false));
    return query
        .map((row) => row.read(count) ?? 0)
        .watchSingle()
        .transform(_storageErrors());
  }

  @override
  Stream<Alert?> watchAlert(String id) =>
      (_db.select(_db.alerts)..where((a) => a.id.equals(id)))
          .watchSingleOrNull()
          .map((row) => row?.toEntity())
          .transform(_storageErrors());

  /// Kiểm trùng và ghi trong một transaction → hai lần gọi sát nhau (vd hai
  /// lần đọc telemetry) không cùng thấy "chưa có" rồi cùng ghi.
  @override
  Future<Result<Alert?>> raise(
    AlertDraft draft, {
    required Duration repeatAfter,
  }) => guardDatabase(
    () => _db.transaction(() async {
      final at = draft.occurredAt.millisecondsSinceEpoch;
      final since = at - repeatAfter.inMilliseconds;
      final recent =
          await (_db.select(_db.alerts)
                ..where(
                  (a) =>
                      a.dedupeKey.equals(draft.key) &
                      a.occurredAtMs.isBiggerThanValue(since),
                )
                ..limit(1))
              .getSingleOrNull();
      if (recent != null) return null;
      final row = AlertsCompanion.insert(
        id: _newId(),
        type: draft.type.name,
        dedupeKey: draft.key,
        occurredAtMs: at,
        tripId: Value(draft.tripId),
        code: Value(draft.code),
        fuelPercent: Value(draft.fuelPercent),
        speedKmh: Value(draft.speedKmh),
      );
      return (await _db.into(_db.alerts).insertReturning(row)).toEntity();
    }),
  );

  @override
  Future<Result<Unit>> markRead(String id) => guardDatabase(() async {
    await (_db.update(_db.alerts)..where((a) => a.id.equals(id))).write(
      const AlertsCompanion(read: Value(true)),
    );
    return unit;
  });

  /// Chỉ cập nhật dòng chưa đọc → không phát lại stream khi đã đọc hết.
  @override
  Future<Result<Unit>> markAllRead() => guardDatabase(() async {
    await (_db.update(_db.alerts)..where((a) => a.read.equals(false))).write(
      const AlertsCompanion(read: Value(true)),
    );
    return unit;
  });

  @override
  Future<Result<Unit>> markHandled(String id) => guardDatabase(() async {
    await (_db.update(
      _db.alerts,
    )..where((a) => a.id.equals(id) & a.handledAtMs.isNull())).write(
      AlertsCompanion(
        read: const Value(true),
        handledAtMs: Value(_now().millisecondsSinceEpoch),
      ),
    );
    return unit;
  });

  @override
  Future<Result<Unit>> linkIncident(String id, String incidentId) =>
      guardDatabase(() async {
        await (_db.update(_db.alerts)..where((a) => a.id.equals(id))).write(
          AlertsCompanion(incidentId: Value(incidentId)),
        );
        return unit;
      });
}

/// Lỗi đọc DB trong stream → [StorageFailure] (cùng mô hình lỗi với
/// `guardDatabase`); Cubit không phải biết exception của Drift.
StreamTransformer<T, T> _storageErrors<T>() => StreamTransformer.fromHandlers(
  handleError: (error, stack, sink) =>
      sink.addError(error is Failure ? error : StorageFailure('$error'), stack),
);
