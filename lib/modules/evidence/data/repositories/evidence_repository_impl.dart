import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/evidence/data/files/evidence_files.dart';
import 'package:fleet_companion/modules/evidence/data/mappers/evidence_row_mappers.dart';
import 'package:fleet_companion/modules/evidence/data/repositories/evidence_signals.dart';
import 'package:fleet_companion/modules/evidence/domain/entities/evidence.dart';
import 'package:fleet_companion/modules/evidence/domain/entities/incident.dart';
import 'package:fleet_companion/modules/evidence/domain/repositories/evidence_repository.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:fleet_companion/shared/error/failure_mapper.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// Sự cố + file bằng chứng trên máy (Drift + thư mục `<support>/evidence`).
///
/// Thứ tự thêm file để app chết ở đâu cũng không hỏng: copy (`.tmp` →
/// `rename`) → ghi hàng `hashing` → hash ở nền → `hashed`. Chết khi copy →
/// [cleanUpFiles] dọn lúc mở app; chết khi hash → bộ gửi hash lại.
@LazySingleton(as: EvidenceRepository)
class EvidenceRepositoryImpl implements EvidenceRepository {
  EvidenceRepositoryImpl(AppDatabase db, EvidenceSignals signals)
    : this.withOptions(db, signals);

  @visibleForTesting
  EvidenceRepositoryImpl.withOptions(
    this._db,
    this._signals, {
    Future<Directory> Function()? root,
    DateTime Function()? now,
    String Function()? newId,
  }) : _rootOf = root ?? evidenceRoot,
       _now = now ?? DateTime.now,
       _newId = newId ?? const Uuid().v4;

  final AppDatabase _db;
  final EvidenceSignals _signals;
  final Future<Directory> Function() _rootOf;
  final DateTime Function() _now;
  final String Function() _newId;

  /// Lấy một lần, dùng lại: DB lưu đường dẫn tương đối với thư mục này (iOS
  /// đổi đường dẫn container sau mỗi lần cập nhật app).
  late final Future<Directory> _root = _rootOf();

  /// Hash đang chạy ở nền – test chờ cho xong.
  final _hashJobs = <Future<void>>{};

  @visibleForTesting
  Future<void> idle() => Future.wait([..._hashJobs]);

  // ---------------------------------------------------------------------------
  // Sự cố
  // ---------------------------------------------------------------------------

  /// Chỉ ghi Drift, không gọi API → báo được cả khi mất mạng. Id do app tạo
  /// để gắn file ngay và để server nhận gửi lại không trùng (`PUT` theo id).
  /// `metaVersion` mặc định 1 > `syncedMetaVersion` 0 → bộ gửi thấy cần gửi.
  @override
  Future<Result<String>> createIncident({
    required IncidentType type,
    String? tripId,
    double? lat,
    double? lng,
  }) => guardDatabase(() async {
    final id = _newId();
    await _db
        .into(_db.incidents)
        .insert(
          IncidentsCompanion.insert(
            id: id,
            type: type.name,
            tripId: Value(tripId),
            lat: Value(lat),
            lng: Value(lng),
            occurredAtMs: _now().millisecondsSinceEpoch,
          ),
        );
    _signals.notify(); // có việc mới cho bộ đồng bộ
    return id;
  });

  /// Phát lại mỗi khi hàng đổi (vd ghi chú); `null` khi sự cố bị xoá.
  @override
  Stream<Incident?> watchIncident(String incidentId) =>
      (_db.select(_db.incidents)..where((i) => i.id.equals(incidentId)))
          .watchSingleOrNull()
          .map((row) => row?.toEntity());

  /// Tăng `metaVersion` cùng câu lệnh → bộ gửi biết còn phải gửi; app chết
  /// cũng không có cảnh ghi chú đã đổi mà phiên bản chưa tăng. `note != ?`:
  /// ghi y như cũ (mất focus mà không sửa) thì không tăng, không gửi thừa.
  @override
  Future<Result<Unit>> updateNote(String incidentId, String note) =>
      guardDatabase(() async {
        final changed = await _db.customUpdate(
          'UPDATE incidents SET note = ?, meta_version = meta_version + 1 '
          'WHERE id = ? AND note != ?',
          variables: [
            Variable.withString(note),
            Variable.withString(incidentId),
            Variable.withString(note),
          ],
          updates: {_db.incidents},
        );
        if (changed > 0) _signals.notify();
        return unit;
      });

  // ---------------------------------------------------------------------------
  // File
  // ---------------------------------------------------------------------------

  /// Thứ tự: copy → ghi hàng → hash ở nền (xem doc class). Trả về ngay sau khi
  /// ghi hàng, không chờ hash – video lớn hash mất vài giây.
  @override
  Future<Result<Evidence>> addFile({
    required String incidentId,
    required String sourcePath,
    required EvidenceKind kind,
  }) => guardDatabase(() async {
    final root = await _root;
    final id = _newId();
    final name = sourcePath.split(Platform.pathSeparator).last;
    final dot = name.lastIndexOf('.');
    final ext = dot < 0 ? '' : name.substring(dot).toLowerCase();
    final relative = relativePathOf(incidentId, id, ext);

    // 1. Copy. Chết ở đây: chỉ còn .tmp / file chưa có hàng → dọn lúc mở app.
    final file = await copyIntoApp(
      root: root,
      sourcePath: sourcePath,
      relativePath: relative,
    );
    final size = await file.length();

    // 2. Hàng `hashing`, sha256 = null. Chết sau bước này: bộ gửi hash lại.
    await _db
        .into(_db.evidenceItems)
        .insert(
          EvidenceItemsCompanion.insert(
            id: id,
            incidentId: incidentId,
            path: relative,
            fileName: name,
            mime: mimeOf(ext, video: kind == EvidenceKind.video),
            sizeBytes: size,
            state: EvidenceState.hashing.name,
            createdAtMs: _now().millisecondsSinceEpoch,
          ),
        );

    // 3. Hash ở nền: UI thấy tile ngay với trạng thái "đang kiểm".
    _hashInBackground(id, file.path);

    // File tạm của image_picker: copy xong là xoá; xoá lỗi không ảnh hưởng gì.
    unawaited(File(sourcePath).delete().then((_) {}, onError: (_) {}));

    final row = await _row(id);
    return row!.toEntity(root);
  });

  /// Không await: đánh dấu [EvidenceSignals.hashing] để bộ gửi không hash
  /// trùng; xong (kể cả lỗi) thì bỏ đánh dấu và báo bộ gửi.
  void _hashInBackground(String id, String path) {
    _signals.hashing.add(id);
    late final Future<void> job;
    job = _hash(id, path).whenComplete(() {
      _signals.hashing.remove(id);
      _hashJobs.remove(job);
      _signals.notify(); // hash xong → có việc cho bộ gửi
    });
    _hashJobs.add(job);
  }

  /// Hash trong isolate, đọc theo stream (không nạp cả file vào RAM).
  Future<void> _hash(String id, String path) async {
    final String hash;
    try {
      hash = await sha256OfFile(path);
    } on FileSystemException {
      await guardDatabase(() => _setState(id, EvidenceState.missingFile));
      return;
    }
    // Chỉ ghi khi vẫn đang `hashing`: trong lúc hash file có thể đã bị xoá
    // hoặc đổi trạng thái → không ghi đè.
    await guardDatabase(
      () =>
          (_db.update(_db.evidenceItems)..where(
                (e) =>
                    e.id.equals(id) &
                    e.state.equals(EvidenceState.hashing.name),
              ))
              .write(
                EvidenceItemsCompanion(
                  sha256: Value(hash),
                  state: Value(EvidenceState.hashed.name),
                ),
              ),
    );
  }

  /// Danh sách màn Ghi nhận sự cố, mới nhất trước. Tiến độ tải do bộ gửi ghi vào DB →
  /// stream tự phát lại, UI không cần được báo riêng.
  @override
  Stream<List<Evidence>> watchEvidence(String incidentId) =>
      (_db.select(_db.evidenceItems)
            ..where((e) => e.incidentId.equals(incidentId))
            ..orderBy([
              (e) => OrderingTerm(
                expression: e.createdAtMs,
                mode: OrderingMode.desc,
              ),
            ]))
          .watch()
          .asyncMap((rows) async {
            final root = await _root;
            return [for (final r in rows) r.toEntity(root)];
          });

  /// Tổng cho nút tròn nổi. `distinct` để không rebuild khi tổng không đổi.
  @override
  Stream<UploadSummary> watchSummary() =>
      (_db.select(_db.evidenceItems)
            ..where((e) => e.state.isNotValue(EvidenceState.verified.name))
            ..orderBy([
              (e) => OrderingTerm(
                expression: e.createdAtMs,
                mode: OrderingMode.desc,
              ),
            ]))
          .watch()
          .map(summaryOf)
          .distinct();

  /// File chưa xong → tổng cho nút nổi. [rows] mới nhất trước.
  @visibleForTesting
  static UploadSummary summaryOf(List<EvidenceRow> rows) {
    var active = 0;
    var errors = 0;
    var uploaded = 0;
    var total = 0;
    String? latest;
    for (final r in rows) {
      final state = r.stateEnum;
      if (state.isActive) {
        active++;
        uploaded += r.uploadedBytes;
        total += r.sizeBytes;
      } else if (state.isError) {
        errors++;
      } else {
        continue;
      }
      // Hàng mới nhất trước → sự cố đầu tiên gặp là sự cố gần nhất.
      latest ??= r.incidentId;
    }
    return UploadSummary(
      activeCount: active,
      errorCount: errors,
      uploadedBytes: uploaded,
      totalBytes: total,
      latestIncidentId: latest,
    );
  }

  /// "Tải lại từ đầu" (sau `mismatch`): đo lại, hash lại, bỏ phiên cũ.
  @override
  Future<Result<Unit>> restart(String evidenceId) => guardDatabase(() async {
    final row = await _row(evidenceId);
    if (row == null) return unit;
    final file = resolve(await _root, row.path);
    // existsSync: lint avoid_slow_async_io.
    if (!file.existsSync()) {
      await _setState(evidenceId, EvidenceState.missingFile);
      return unit;
    }
    // File có thể đã đổi (kích thước) → đo lại, hash lại, phiên mới từ 0.
    await (_db.update(
      _db.evidenceItems,
    )..where((e) => e.id.equals(evidenceId))).write(
      EvidenceItemsCompanion(
        sizeBytes: Value(await file.length()),
        sha256: const Value(null),
        uploadId: const Value(null),
        uploadedBytes: const Value(0),
        state: Value(EvidenceState.hashing.name),
      ),
    );
    _hashInBackground(evidenceId, file.path);
    return unit;
  });

  /// Xoá hàng trước rồi mới xoá file: chết giữa chừng chỉ còn file mồ côi
  /// ([cleanUpFiles] dọn), không còn hàng trỏ tới file đã mất. Phiên trên
  /// server (nếu đang tải dở) bị bỏ – server tự dọn khi hết hạn.
  @override
  Future<Result<Unit>> delete(String evidenceId) => guardDatabase(() async {
    final row = await _row(evidenceId);
    if (row == null) return unit;
    await (_db.delete(
      _db.evidenceItems,
    )..where((e) => e.id.equals(evidenceId))).go();
    final file = resolve(await _root, row.path);
    if (file.existsSync()) await file.delete();
    return unit;
  });

  /// Gọi lúc mở app (bootstrap): xoá `.tmp` (copy dở) và file không có hàng
  /// (app chết giữa copy và insert, hoặc giữa xoá hàng và xoá file).
  @override
  Future<Result<Unit>> cleanUpFiles() => guardDatabase(() async {
    final rows = await _db.select(_db.evidenceItems).get();
    final removed = await removeOrphanFiles(await _root, {
      for (final r in rows) r.path,
    });
    if (removed > 0) debugPrint('Evidence: đã dọn $removed file mồ côi');
    return unit;
  });

  Future<EvidenceRow?> _row(String id) => (_db.select(
    _db.evidenceItems,
  )..where((e) => e.id.equals(id))).getSingleOrNull();

  Future<void> _setState(String id, EvidenceState state) =>
      (_db.update(_db.evidenceItems)..where((e) => e.id.equals(id))).write(
        EvidenceItemsCompanion(state: Value(state.name)),
      );
}
