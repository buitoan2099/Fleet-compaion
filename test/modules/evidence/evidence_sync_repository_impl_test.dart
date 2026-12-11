import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/evidence/data/datasources/uploads_client.dart';
import 'package:fleet_companion/modules/evidence/data/models/evidence_upload_dto.dart';
import 'package:fleet_companion/modules/evidence/data/repositories/evidence_signals.dart';
import 'package:fleet_companion/modules/evidence/data/repositories/evidence_sync_repository_impl.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockClient extends Mock implements UploadsClient;

DioException _status(int code) => DioException(
  requestOptions: RequestOptions(),
  type: DioExceptionType.badResponse,
  response: Response<void>(requestOptions: RequestOptions(), statusCode: code),
);

void main() {
  late Directory root;
  late AppDatabase db;
  late _MockClient client;
  late EvidenceSignals signals;
  late EvidenceSyncRepositoryImpl repo;

  /// File thử 2500 byte, chunk 1000.
  final bytes = Uint8List.fromList([for (var i = 0; i < 2500; i++) i % 251]);
  final hash = '${sha256.convert(bytes)}';

  setUpAll(() {
    registerFallbackValue(
      const CreateUploadDto(
        incidentId: '',
        fileName: '',
        size: 0,
        sha256: '',
        mime: '',
      ),
    );
    registerFallbackValue(Uint8List(0));
  });

  setUp(() async {
    root = await Directory.systemTemp.createTemp('evidence_sync');
    db = AppDatabase(NativeDatabase.memory());
    client = _MockClient();
    signals = EvidenceSignals();
    repo = EvidenceSyncRepositoryImpl.withOptions(
      db,
      client,
      signals,
      root: () async => root,
    );
    await File('${root.path}/inc/e1.mp4').create(recursive: true);
    await File('${root.path}/inc/e1.mp4').writeAsBytes(bytes);
  });

  tearDown(() async {
    await db.close();
    await root.delete(recursive: true);
  });

  Future<void> insert({
    String state = 'hashed',
    String? sha = 'use-hash',
    String? uploadId,
    int uploaded = 0,
    int? size,
  }) => db
      .into(db.evidenceItems)
      .insert(
        EvidenceItemsCompanion.insert(
          id: 'e1',
          incidentId: 'inc',
          path: 'inc/e1.mp4',
          fileName: 'e1.mp4',
          mime: 'video/mp4',
          sizeBytes: size ?? bytes.length,
          sha256: Value(sha == 'use-hash' ? hash : sha),
          state: state,
          uploadId: Value(uploadId),
          uploadedBytes: Value(uploaded),
          chunkSize: const Value(1000),
          createdAtMs: 0,
        ),
      );

  /// Sự cố 'inc'; [submitted] = đã bấm "Gửi sự cố".
  Future<void> incident({
    int meta = 1,
    int synced = 0,
    bool submitted = true,
  }) => db
      .into(db.incidents)
      .insert(
        IncidentsCompanion.insert(
          id: 'inc',
          type: 'dtc',
          occurredAtMs: 0,
          metaVersion: Value(meta),
          syncedMetaVersion: Value(synced),
          submittedAtMs: Value(submitted ? 1 : null),
        ),
      );

  Future<EvidenceRow> row() => (db.select(
    db.evidenceItems,
  )..where((e) => e.id.equals('e1'))).getSingle();

  void serverAccepts() {
    when(() => client.create(any())).thenAnswer(
      (_) async => const UploadSessionDto(
        uploadId: 'u1',
        offset: 0,
        chunkSize: 1000,
        state: 'uploading',
      ),
    );
    when(() => client.patch('u1', any(), any())).thenAnswer(
      (inv) async =>
          (inv.positionalArguments[1] as int) +
          (inv.positionalArguments[2] as Uint8List).length,
    );
    when(() => client.complete('u1')).thenAnswer((_) async {});
  }

  test(
    'tạo phiên → 3 chunk → complete → verified; chunk đúng nội dung',
    () async {
      await insert();
      serverAccepts();

      final results = <bool>[];
      while (true) {
        final r = await repo.uploadStep('e1');
        results.add(r.valueOrNull!);
        if (!r.valueOrNull!) break;
      }

      expect(results, [true, true, true, true, false]);
      expect((await row()).state, 'verified');
      final sent = verify(() => client.patch('u1', captureAny(), captureAny()))
          .captured;
      expect(sent[0], 0);
      expect(sent[2], 1000);
      expect(sent[4], 2000);
      expect((sent[5] as Uint8List).length, 500);
      expect(sent[1], bytes.sublist(0, 1000));
    },
  );

  test('409 khi PATCH → HEAD → lưu offset server, không trả Err', () async {
    await insert(state: 'uploading', uploadId: 'u1');
    when(() => client.patch('u1', 0, any()))
        .thenAnswer((_) async => throw _status(409));
    when(() => client.head('u1')).thenAnswer((_) async => 1000);

    final r = await repo.uploadStep('e1');

    expect(r, const Ok(true));
    expect((await row()).uploadedBytes, 1000);
  });

  test('404 (server mất phiên / hết hạn) → bỏ phiên, tạo lại từ 0', () async {
    await insert(state: 'uploading', uploadId: 'u1', uploaded: 1000);
    when(() => client.patch('u1', 1000, any()))
        .thenAnswer((_) async => throw _status(404));

    expect(await repo.uploadStep('e1'), const Ok(true));
    final r = await row();
    expect(r.uploadId, isNull);
    expect(r.uploadedBytes, 0);
    expect(r.state, 'hashed');
  });

  test('422 khi complete → mismatch, hết việc', () async {
    await insert(state: 'uploading', uploadId: 'u1', uploaded: 2500);
    when(() => client.complete('u1'))
        .thenAnswer((_) async => throw _status(422));

    expect(await repo.uploadStep('e1'), const Ok(false));
    expect((await row()).state, 'mismatch');
  });

  test('lỗi mạng → Err, giữ nguyên tiến độ', () async {
    await insert(state: 'uploading', uploadId: 'u1', uploaded: 1000);
    when(() => client.patch('u1', 1000, any())).thenAnswer(
      (_) async => throw DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionError,
      ),
    );

    expect(await repo.uploadStep('e1'), isA<Err<bool>>());
    expect((await row()).uploadedBytes, 1000);
  });

  test('file mất → missingFile, không gọi server', () async {
    await insert();
    await File('${root.path}/inc/e1.mp4').delete();

    expect(await repo.uploadStep('e1'), const Ok(false));
    expect((await row()).state, 'missingFile');
    verifyZeroInteractions(client);
  });

  test('file đổi kích thước sau khi hash → mismatch, không PATCH', () async {
    await insert(state: 'uploading', uploadId: 'u1', size: 3000);

    expect(await repo.uploadStep('e1'), const Ok(false));
    expect((await row()).state, 'mismatch');
    verifyNever(() => client.patch(any(), any(), any()));
  });

  test('sha256 null (app chết khi hash) → bước riêng tính lại', () async {
    await insert(state: 'hashing', sha: null);

    expect(await repo.uploadStep('e1'), const Ok(true));
    final r = await row();
    expect(r.sha256, hash);
    expect(r.state, 'hashed');
  });

  test('đang hash ở nền → bỏ qua (không hash trùng)', () async {
    await incident();
    await insert(state: 'hashing', sha: null);
    expect((await repo.pendingEvidence()).valueOrNull, ['e1']);
    signals.hashing.add('e1');

    expect((await repo.pendingEvidence()).valueOrNull, isEmpty);
    expect(await repo.uploadStep('e1'), const Ok(false));
  });

  test('sự cố nháp: không gửi sự cố, không tải file', () async {
    await incident(submitted: false);
    await insert();

    expect((await repo.pendingIncidents()).valueOrNull, isEmpty);
    expect((await repo.pendingEvidence()).valueOrNull, isEmpty);
  });

  group('sự cố', () {
    setUpAll(() {
      registerFallbackValue(
        IncidentUploadDto(type: '', occurredAt: DateTime(2026)),
      );
    });

    test('chưa gửi → pending; PUT xong → hết pending', () async {
      await incident();
      when(() => client.putIncident('inc', any())).thenAnswer((_) async {});

      expect((await repo.pendingIncidents()).valueOrNull, ['inc']);
      expect(await repo.uploadIncident('inc'), const Ok(false));
      expect((await repo.pendingIncidents()).valueOrNull, isEmpty);
    });
  });
}
