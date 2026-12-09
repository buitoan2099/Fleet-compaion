import 'package:drift/drift.dart';
import 'package:fleet_companion/modules/sync/data/local/sync_tables.dart';
import 'package:fleet_companion/modules/trip/data/local/trip_tables.dart';

part 'app_database.g.dart';

/// Một database cho cả app: gom bảng của các module (ngoại lệ duy nhất được
/// import `modules/*/data`, xem `_allowed` trong test kiến trúc) để có
/// transaction chung khi cần.
@DriftDatabase(tables: [TripRecords, TripPoints, SyncJobs])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}
