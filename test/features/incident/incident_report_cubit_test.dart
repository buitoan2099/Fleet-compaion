import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/incident/bloc/incident_report_cubit.dart';
import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/media/media_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockEvidence extends Mock implements EvidenceRepository;

class _MockPicker extends Mock implements MediaPicker;

final _t0 = DateTime.utc(2026, 12, 10, 9);

Evidence _file(String id, EvidenceState state) => Evidence(
  id: id,
  incidentId: 'inc',
  fileName: '$id.jpg',
  kind: EvidenceKind.photo,
  sizeBytes: 10,
  state: state,
  uploadedBytes: 0,
  createdAt: _t0,
);

void main() {
  late _MockEvidence evidence;
  late _MockPicker picker;
  late StreamController<List<Evidence>> files;

  setUpAll(() => registerFallbackValue(EvidenceKind.photo));

  setUp(() {
    evidence = _MockEvidence();
    picker = _MockPicker();
    files = StreamController.broadcast();
    when(() => evidence.watchIncident(any())).thenAnswer(
      (_) => Stream.value(
        Incident(id: 'inc', type: IncidentType.other, occurredAt: _t0),
      ),
    );
    when(() => evidence.watchEvidence(any())).thenAnswer((_) => files.stream);
    when(() => evidence.updateNote(any(), any()))
        .thenAnswer((_) async => const Ok(unit));
  });

  tearDown(() => files.close());

  IncidentReportCubit build() => IncidentReportCubit(evidence, picker);

  blocTest<IncidentReportCubit, IncidentReportState>(
    'create → tạo sự cố gắn chuyến + vị trí rồi nghe thông tin và file',
    setUp: () => when(
      () => evidence.createIncident(
        type: IncidentType.other,
        tripId: 't1',
        lat: 10.5,
        lng: 106.7,
      ),
    ).thenAnswer((_) async => const Ok('inc')),
    build: build,
    act: (c) async {
      await c.create(tripId: 't1', lat: 10.5, lng: 106.7);
      await pumpEventQueue();
      files.add([_file('a', EvidenceState.verified)]);
      await pumpEventQueue();
    },
    verify: (c) {
      expect(c.state.incidentId, 'inc');
      expect(c.state.incident?.type, IncidentType.other);
      expect(c.state.evidence.single.id, 'a');
      expect(c.state.verifiedCount, 1);
    },
  );

  blocTest<IncidentReportCubit, IncidentReportState>(
    'tạo lỗi → openFailure',
    setUp: () =>
        when(() => evidence.createIncident(type: IncidentType.other))
            .thenAnswer((_) async => const Err(StorageFailure('disk'))),
    build: build,
    act: (c) => c.create(),
    expect: () => [
      isA<IncidentReportState>().having(
        (s) => s.openFailure,
        'openFailure',
        isA<StorageFailure>(),
      ),
    ],
  );

  group('capture', () {
    blocTest<IncidentReportCubit, IncidentReportState>(
      'chụp xong → addFile; khoá nút trong lúc chụp',
      setUp: () {
        when(() => picker.takePhoto())
            .thenAnswer((_) async => const Ok('/tmp/p.jpg'));
        when(
          () => evidence.addFile(
            incidentId: 'inc',
            sourcePath: '/tmp/p.jpg',
            kind: EvidenceKind.photo,
          ),
        ).thenAnswer((_) async => Ok(_file('p', EvidenceState.hashing)));
      },
      build: build,
      act: (c) async {
        c.open('inc');
        await c.capture(EvidenceKind.photo);
      },
      verify: (c) {
        verify(
          () => evidence.addFile(
            incidentId: 'inc',
            sourcePath: '/tmp/p.jpg',
            kind: EvidenceKind.photo,
          ),
        ).called(1);
        expect(c.state.capturing, isFalse);
      },
    );

    test('huỷ camera → Ok(null), không thêm file', () async {
      when(() => picker.recordVideo()).thenAnswer((_) async => const Ok(null));
      final c = build()..open('inc');

      expect(await c.capture(EvidenceKind.video), const Ok<Evidence?>(null));
      verifyNever(
        () => evidence.addFile(
          incidentId: any(named: 'incidentId'),
          sourcePath: any(named: 'sourcePath'),
          kind: any(named: 'kind'),
        ),
      );
      await c.close();
    });

    test('camera lỗi → Err để UI báo', () async {
      when(() => picker.takePhoto()).thenAnswer(
        (_) async => const Err(NativeFailure('camera_access_denied')),
      );
      final c = build()..open('inc');

      expect(await c.capture(EvidenceKind.photo), isA<Err<Evidence?>>());
      await c.close();
    });
  });

  group('ghi chú', () {
    test('chỉ lưu khi saveNote (mất focus), không theo từng phím', () async {
      final c = build()
        ..open('inc')
        ..draftNote = 'p'
        ..draftNote = 'phanh gấp ';
      verifyNever(() => evidence.updateNote(any(), any()));

      await c.saveNote();
      verify(() => evidence.updateNote('inc', 'phanh gấp')).called(1);

      await c.saveNote(); // không đổi gì → không lưu lại
      verifyNever(() => evidence.updateNote(any(), any()));
      await c.close();
    });

    test('rời màn khi chưa lưu → lưu trong close()', () async {
      final c = build()
        ..open('inc')
        ..draftNote = 'ghi chú';

      await c.close();

      verify(() => evidence.updateNote('inc', 'ghi chú')).called(1);
    });
  });

  blocTest<UploadIndicatorCubit, UploadSummary>(
    'UploadIndicatorCubit phát lại tổng từ watchSummary',
    setUp: () => when(() => evidence.watchSummary()).thenAnswer(
      (_) => Stream.value(
        const UploadSummary(
          activeCount: 2,
          uploadedBytes: 5,
          totalBytes: 10,
          latestIncidentId: 'inc',
        ),
      ),
    ),
    build: () => UploadIndicatorCubit(evidence),
    expect: () => [
      const UploadSummary(
        activeCount: 2,
        uploadedBytes: 5,
        totalBytes: 10,
        latestIncidentId: 'inc',
      ),
    ],
  );
}
