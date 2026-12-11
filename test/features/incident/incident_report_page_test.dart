import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/incident/bloc/incident_report_cubit.dart';
import 'package:fleet_companion/features/incident/pages/incident_report_page.dart';
import 'package:fleet_companion/features/incident/widgets/attachment_tile.dart';
import 'package:fleet_companion/features/incident/widgets/evidence_detail_sheet.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockCubit extends MockCubit<IncidentReportState>
    implements IncidentReportCubit;

void main() {
  late _MockCubit cubit;
  final at = DateTime(2026, 12, 11, 9, 38);

  Evidence file(String id, String name, EvidenceState state) => Evidence(
    id: id,
    incidentId: 'i1',
    fileName: name,
    kind: EvidenceKind.video,
    sizeBytes: 1000,
    state: state,
    uploadedBytes: state == EvidenceState.verified ? 1000 : 400,
    createdAt: at,
  );

  setUp(() {
    cubit = _MockCubit();
    when(() => cubit.state).thenReturn(
      IncidentReportState(
        incidentId: 'i1',
        incident: Incident(id: 'i1', type: IncidentType.dtc, occurredAt: at),
        evidence: [
          file('e1', 'first.mp4', EvidenceState.verified),
          file('e2', 'second.mp4', EvidenceState.uploading),
        ],
      ),
    );
  });

  Future<void> pump(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BlocProvider<IncidentReportCubit>.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const IncidentReportPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder tile(String id) =>
      find.byWidgetPredicate((w) => w is AttachmentTile && w.evidence.id == id);

  testWidgets('điện thoại → không có pane; bấm file mở bottom sheet', (
    tester,
  ) async {
    await pump(tester, const Size(390, 844));
    expect(find.byType(EvidenceDetailSheet), findsNothing);

    await tester.tap(tile('e2'));
    await tester.pumpAndSettle();
    expect(find.byType(EvidenceDetailSheet), findsOneWidget);
  });

  testWidgets('màn rộng → chi tiết file đầu ở pane phải; bấm file đổi pane', (
    tester,
  ) async {
    await pump(tester, const Size(1200, 900));

    EvidenceDetailSheet detail() =>
        tester.widget(find.byType(EvidenceDetailSheet));
    expect(detail().evidenceId, 'e1');
    expect(detail().embedded, isTrue);
    expect(tester.widget<AttachmentTile>(tile('e1')).selected, isTrue);

    await tester.tap(tile('e2'));
    await tester.pumpAndSettle();
    // Vẫn một chi tiết (không mở thêm sheet), giờ là file thứ hai.
    expect(find.byType(EvidenceDetailSheet), findsOneWidget);
    expect(detail().evidenceId, 'e2');
    expect(tester.widget<AttachmentTile>(tile('e2')).selected, isTrue);
    expect(tester.widget<AttachmentTile>(tile('e1')).selected, isFalse);
  });
}
