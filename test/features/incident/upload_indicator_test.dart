import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/features/incident/widgets/upload_indicator.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/widgets/list_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class _MockCubit extends MockCubit<UploadIndicatorState>
    implements UploadIndicatorCubit;

void main() {
  late _MockCubit cubit;

  setUp(() => cubit = _MockCubit());

  /// Router thật: kiểm nút điều hướng đúng `/incident/<id>`.
  Future<void> pumpState(
    WidgetTester tester,
    UploadIndicatorState state,
  ) async {
    when(() => cubit.state).thenReturn(state);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: Align(
              alignment: Alignment.bottomRight,
              child: BlocProvider<UploadIndicatorCubit>.value(
                value: cubit,
                child: const UploadIndicator(),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/incident/:id',
          builder: (_, state) => Text('incident ${state.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    // pump (không pumpAndSettle): mũi tên lặp mãi.
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> pump(WidgetTester tester, UploadSummary summary) => pumpState(
    tester,
    UploadIndicatorActive(
      summary,
      incidents: summary.incidents,
      progress: summary.progress,
    ),
  );

  testWidgets('không có file chưa xong → ẩn', (tester) async {
    await pumpState(tester, const UploadIndicatorHidden());

    expect(find.bySemanticsLabel(RegExp('Uploading')), findsNothing);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('đang tải 2 file → vòng tiến độ, badge 2, nhãn đọc màn hình', (
    tester,
  ) async {
    await pump(
      tester,
      const UploadSummary(
        activeCount: 2,
        uploadedBytes: 73,
        totalBytes: 100,
        latestIncidentId: 'inc',
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(tester.getSize(find.byType(InkWell)), const Size(52, 52));
    expect(find.text('2'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Uploading 2 evidence files, 73%'),
      findsOneWidget,
    );
  });

  testWidgets('chỉ còn file lỗi → nhãn lỗi', (tester) async {
    await pump(
      tester,
      const UploadSummary(errorCount: 1, latestIncidentId: 'inc'),
    );

    expect(find.bySemanticsLabel('1 evidence files failed'), findsOneWidget);
  });

  IncidentUpload inc(String id) => IncidentUpload(
    incidentId: id,
    type: IncidentType.dtc,
    occurredAt: DateTime(2026, 12, 11, 9, 5),
    activeCount: 1,
    uploadedBytes: 4,
    totalBytes: 10,
  );

  testWidgets('1 sự cố → bấm mở thẳng màn Ghi nhận sự cố', (tester) async {
    await pump(
      tester,
      UploadSummary(
        activeCount: 1,
        totalBytes: 10,
        latestIncidentId: 'inc-7',
        incidents: [inc('inc-7')],
      ),
    );

    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('incident inc-7'), findsOneWidget);
  });

  testWidgets('≥ 2 sự cố → sheet liệt kê, chọn → mở sự cố đó', (tester) async {
    await pump(
      tester,
      UploadSummary(
        activeCount: 2,
        totalBytes: 20,
        latestIncidentId: 'b',
        incidents: [inc('b'), inc('a')],
      ),
    );

    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Uploading evidence'), findsOneWidget);
    expect(find.text('Uploading 1 files · 40%'), findsNWidgets(2));

    await tester.tap(find.byType(ListItemCard).last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('incident a'), findsOneWidget);
  });

  testWidgets('tải xong (1 sự cố) → vẫn mở sheet; chọn → mở sự cố, không ẩn', (
    tester,
  ) async {
    await pumpState(tester, UploadIndicatorDone([inc('inc-3')]));

    expect(
      find.bySemanticsLabel('Evidence uploaded – tap to view'),
      findsOneWidget,
    );
    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Evidence uploaded'), findsOneWidget);
    expect(find.text('All files uploaded'), findsOneWidget);

    await tester.tap(find.byType(ListItemCard));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('incident inc-3'), findsOneWidget);
    verifyNever(() => cubit.hide());
  });

  testWidgets('sheet "xong" có nút Ẩn → gọi hide', (tester) async {
    await pumpState(tester, UploadIndicatorDone([inc('b'), inc('a')]));

    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('All files uploaded'), findsNWidgets(2));

    await tester.tap(find.text('Hide'));
    await tester.pump();
    verify(() => cubit.hide()).called(1);
  });

  testWidgets('đang tải ≥ 2 sự cố → sheet không có nút Ẩn', (tester) async {
    await pump(
      tester,
      UploadSummary(
        activeCount: 2,
        totalBytes: 20,
        latestIncidentId: 'b',
        incidents: [inc('b'), inc('a')],
      ),
    );

    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Hide'), findsNothing);
  });
}
