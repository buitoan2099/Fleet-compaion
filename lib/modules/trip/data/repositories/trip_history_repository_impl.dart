import 'package:drift/drift.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/data/datasources/trip_api.dart';
import 'package:fleet_companion/modules/trip/data/mappers/trip_row_mappers.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_summary.dart';
import 'package:fleet_companion/modules/trip/domain/repositories/trip_history_repository.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:injectable/injectable.dart';

/// Đọc bảng `trips` / `track_points` (do `TripSyncRepositoryImpl` ghi).
/// Chỉ chuyến `finished` – chuyến đang ghi / gián đoạn còn ghi tiếp được.
/// Đọc một lần; màn tự đọc lại khi hiện lại.
@LazySingleton(as: TripHistoryRepository)
class TripHistoryRepositoryImpl implements TripHistoryRepository {
  TripHistoryRepositoryImpl(this._db, this._api);

  final AppDatabase _db;
  final TripApi _api;

  static const _finished = 'finished';

  @override
  Future<Result<List<TripSummary>>> listTrips({
    required int limit,
    DateTime? before,
  }) => guardDatabase(() async {
    final rows =
        await (_db.select(_db.tripRecords)
              ..where(
                (t) =>
                    t.status.equals(_finished) &
                    (before == null
                        ? const Constant(true)
                        : t.startedAtMs.isSmallerThanValue(
                            before.millisecondsSinceEpoch,
                          )),
              )
              ..orderBy([
                (t) => OrderingTerm(
                  expression: t.startedAtMs,
                  mode: OrderingMode.desc,
                ),
              ])
              ..limit(limit))
            .get();
    return [for (final r in rows) r.toSummary()];
  });

  @override
  Future<Result<List<TripSummary>>> tripsSince(DateTime from) =>
      guardDatabase(() async {
        final rows =
            await (_db.select(_db.tripRecords)..where(
                  (t) =>
                      t.status.equals(_finished) &
                      t.startedAtMs.isBiggerOrEqualValue(
                        from.millisecondsSinceEpoch,
                      ),
                ))
                .get();
        return [for (final r in rows) r.toSummary()];
      });

  @override
  Future<Result<TripSummary?>> getTrip(String tripId) =>
      guardDatabase(() async {
        final row = await (_db.select(
          _db.tripRecords,
        )..where((t) => t.id.equals(tripId))).getSingleOrNull();
        return row?.toSummary();
      });

  @override
  Future<Result<List<TrackPoint>>> loadPoints(String tripId) async {
    final local = await guardDatabase(() async {
      final trip = await (_db.select(
        _db.tripRecords,
      )..where((t) => t.id.equals(tripId))).getSingleOrNull();
      final points =
          await (_db.select(_db.tripPoints)
                ..where((p) => p.tripId.equals(tripId))
                ..orderBy([(p) => OrderingTerm(expression: p.seq)]))
              .get();
      return (trip: trip, points: [for (final p in points) p.toEntity()]);
    });
    if (local case Err(:final failure)) return Err(failure);
    final (:trip, :points) = local.valueOrNull!;
    // Còn trên máy, hoặc chuyến không có điểm nào → không cần mạng.
    if (points.isNotEmpty || trip == null || trip.lastSeq == 0) {
      return Ok(points);
    }
    // Điểm đã bị dọn (đồng bộ xong quá `keepPointsFor`) → server là bản duy
    // nhất. Không ghi lại vào DB: chỉ để xem, ghi lại thì lần dọn sau lại xoá.
    final remote = await guardApi(() => _api.getPoints(tripId));
    return switch (remote) {
      Ok(value: final dtos) => Ok([for (final d in dtos) d.toEntity()]),
      Err(:final failure) => Err(failure),
    };
  }
}
