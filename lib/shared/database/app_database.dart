import 'package:drift/drift.dart';
import 'package:fleet_companion/modules/alert/data/local/alert_tables.dart';
import 'package:fleet_companion/modules/evidence/data/local/evidence_tables.dart';
import 'package:fleet_companion/modules/sync/data/local/sync_tables.dart';
import 'package:fleet_companion/modules/trip/data/local/trip_tables.dart';

part 'app_database.g.dart';

/// Một database cho cả app: gom bảng của các module (ngoại lệ duy nhất được
/// import `modules/*/data`, xem `_allowed` trong test kiến trúc) để có
/// transaction chung khi cần.
@DriftDatabase(
  tables: [TripRecords, TripPoints, SyncJobs, Incidents, EvidenceItems, Alerts],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      //thêm bảng mới. Bảng cũ giữ nguyên dữ liệu
      if (from < 2) {
        await m.createTable(incidents);
        await m.createTable(evidenceItems);
      }
      if (from < 3) {
        await m.createTable(alerts);
        await m.createIndex(alertsKeyTime);
      }
    },
  );
}
