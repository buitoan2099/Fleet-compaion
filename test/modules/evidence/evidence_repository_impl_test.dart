import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:fleet_companion/modules/evidence/data/files/evidence_files.dart';
import 'package:fleet_companion/modules/evidence/data/repositories/evidence_repository_impl.dart';
import 'package:fleet_companion/modules/evidence/data/repositories/evidence_signals.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory root;
  late Directory picked;
  late AppDatabase db;
  late EvidenceSignals signals;
  late EvidenceRepositoryImpl repo;
  var ids = 0;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('evidence_root');
    picked = await Directory.systemTemp.createTemp('picker');
    db = AppDatabase(NativeDatabase.memory());
    signals = EvidenceSignals();
    ids = 0;
    repo = EvidenceRepositoryImpl.withOptions(
      db,
      signals,
      root: () async => root,
      now: () => DateTime.utc(2026, 12, 10, 9).add(Duration(seconds: ids)),
      newId: () => 'id${++ids}',
    );
  });

  tearDown(() async {
    await repo.idle();
    await db.close();
    await root.delete(recursive: true);
    await picked.delete(recursive: true);
  });

  Future<String> pick(String name, List<int> bytes) async {
    final f = File('${picked.path}/$name');
    await f.writeAsBytes(bytes);
    return f.path;
  }

  test(
    'addFile: copy vào <incident>/<id><ext>, xoá file tạm, hash ở nền',
    () async {
      final source = await pick('IMG_1.JPG', [1, 2, 3]);

      final added = (await repo.addFile(
        incidentId: 'inc',
        sourcePath: source,
        kind: EvidenceKind.photo,
      )).valueOrNull!;

      expect(added.state, EvidenceState.hashing);
      expect(added.localPath, '${root.path}/inc/id1.jpg');
      expect(await File(added.localPath!).readAsBytes(), [1, 2, 3]);

      await repo.idle();
      await pumpEventQueue();
      expect(File(source).existsSync(), isFalse);
      final row = await db.select(db.evidenceItems).getSingle();
      expect(row.path, 'inc/id1.jpg', reason: 'lưu đường dẫn tương đối');
      expect(row.mime, 'image/jpeg');
      expect(row.state, 'hashed');
      expect(row.sha256, '${sha256.convert([1, 2, 3])}');
      expect(signals.hashing, isEmpty);
    },
  );

  test('watchSummary: đếm file chưa xong + lỗi, sự cố mới nhất', () async {
    await repo.addFile(
      incidentId: 'a',
      sourcePath: await pick('v.mp4', List.filled(100, 1)),
      kind: EvidenceKind.video,
    );
    await repo.addFile(
      incidentId: 'b',
      sourcePath: await pick('p.jpg', List.filled(50, 2)),
      kind: EvidenceKind.photo,
    );
    await repo.idle();

    final s = await repo.watchSummary().first;
    expect(s.activeCount, 2);
    expect(s.totalBytes, 150);
    expect(s.latestIncidentId, 'b');
    expect(s.isVisible, isTrue);
  });

  test('summaryOf: verified không tính; lỗi tính riêng', () {
    EvidenceRow r(String state, {int size = 10, int up = 0}) => EvidenceRow(
      id: state,
      incidentId: 'i-$state',
      path: '',
      fileName: '',
      mime: '',
      sizeBytes: size,
      state: state,
      uploadedBytes: up,
      chunkSize: 1,
      createdAtMs: 0,
    );
    final s = EvidenceRepositoryImpl.summaryOf([
      r('missingFile'),
      r('uploading', up: 5),
      r('verified'),
    ]);
    expect(s.activeCount, 1);
    expect(s.errorCount, 1);
    expect(s.uploadedBytes, 5);
    expect(s.totalBytes, 10);
    expect(s.latestIncidentId, 'i-missingFile');
  });

  test('restart: bỏ phiên, hash lại; file mất → missingFile', () async {
    final added = (await repo.addFile(
      incidentId: 'inc',
      sourcePath: await pick('a.jpg', [9]),
      kind: EvidenceKind.photo,
    )).valueOrNull!;
    await repo.idle();
    await db
        .update(db.evidenceItems)
        .write(
          const EvidenceItemsCompanion(
            state: Value('mismatch'),
            uploadId: Value('u1'),
            uploadedBytes: Value(1),
          ),
        );

    await repo.restart(added.id);
    await repo.idle();
    var row = await db.select(db.evidenceItems).getSingle();
    expect(row.state, 'hashed');
    expect(row.uploadId, isNull);
    expect(row.uploadedBytes, 0);

    await File(added.localPath!).delete();
    await repo.restart(added.id);
    row = await db.select(db.evidenceItems).getSingle();
    expect(row.state, 'missingFile');
  });

  test('updateNote tăng metaVersion, ghi giống cũ thì không', () async {
    final id = (await repo.createIncident(type: IncidentType.harshBraking))
        .valueOrNull!;

    await repo.updateNote(id, 'phanh gấp ở ngã tư');
    await repo.updateNote(id, 'phanh gấp ở ngã tư');

    final row = await db.select(db.incidents).getSingle();
    expect(row.metaVersion, 2);
    expect(row.note, 'phanh gấp ở ngã tư');
  });

  test(
    'delete xoá hàng + file; cleanUpFiles dọn .tmp và file không hàng',
    () async {
      final added = (await repo.addFile(
        incidentId: 'inc',
        sourcePath: await pick('a.jpg', [1]),
        kind: EvidenceKind.photo,
      )).valueOrNull!;
      await repo.idle();
      final orphan = File('${root.path}/inc/old.jpg')..writeAsBytesSync([0]);
      final tmp = File('${root.path}/inc/x.jpg.tmp')..writeAsBytesSync([0]);

      await repo.cleanUpFiles();
      expect(orphan.existsSync(), isFalse);
      expect(tmp.existsSync(), isFalse);
      expect(File(added.localPath!).existsSync(), isTrue);

      await repo.delete(added.id);
      expect(File(added.localPath!).existsSync(), isFalse);
      expect(await db.select(db.evidenceItems).get(), isEmpty);
    },
  );

  test('sha256OfFile khớp crypto', () async {
    final path = await pick('h.bin', List.generate(70000, (i) => i % 256));
    expect(
      await sha256OfFile(path),
      '${sha256.convert(List.generate(70000, (i) => i % 256))}',
    );
  });
}
