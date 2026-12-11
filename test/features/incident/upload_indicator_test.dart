import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/features/incident/widgets/upload_indicator.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class _MockCubit extends MockCubit<UploadSummary>
    implements UploadIndicatorCubit;

void main() {
  late _MockCubit cubit;

  setUp(() => cubit = _MockCubit());

  /// Router thật: kiểm nút điều hướng đúng `/incident/<id>`.
  Future<void> pump(WidgetTester tester, UploadSummary summary) async {
    when(() => cubit.state).thenReturn(summary);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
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

  testWidgets('không có file chưa xong → ẩn', (tester) async {
    await pump(tester, const UploadSummary());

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

  testWidgets('bấm → mở màn Ghi nhận sự cố của sự cố gần nhất', (tester) async {
    await pump(
      tester,
      const UploadSummary(
        activeCount: 1,
        totalBytes: 10,
        latestIncidentId: 'inc-7',
      ),
    );

    await tester.tap(find.byType(UploadIndicator));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('incident inc-7'), findsOneWidget);
  });
}
