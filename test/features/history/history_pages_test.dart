import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/features/history/bloc/history_bloc.dart';
import 'package:fleet_companion/features/history/bloc/trip_detail_cubit.dart';
import 'package:fleet_companion/features/history/pages/history_page.dart';
import 'package:fleet_companion/features/history/pages/trip_detail_page.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class _MockHistoryBloc extends MockBloc<HistoryEvent, HistoryState>
    implements HistoryBloc;

class _MockDetailCubit extends MockCubit<TripDetailState>
    implements TripDetailCubit;

void main() {
  final today = DateTime.now();
  final start = DateTime(today.year, today.month, today.day, 8, 30);
  final trip = TripSummary(
    id: 't1',
    startedAt: start.toUtc(),
    endedAt: start.add(const Duration(minutes: 24)).toUtc(),
    distanceM: 12400,
    synced: true,
  );

  Future<void> pump(WidgetTester tester, Widget page) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => page),
        GoRoute(
          path: '/history/trip/:id',
          builder: (_, s) => Text('detail ${s.pathParameters['id']}'),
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
    await tester.pumpAndSettle();
  }

  group('HistoryPage', () {
    late _MockHistoryBloc bloc;
    setUp(() => bloc = _MockHistoryBloc());

    Widget page() => BlocProvider<HistoryBloc>.value(
      value: bloc,
      child: const HistoryPage(),
    );

    testWidgets('chưa có chuyến → EmptyState + nút bắt đầu', (tester) async {
      when(() => bloc.state).thenReturn(const HistoryState(loading: false));
      await pump(tester, page());

      expect(find.text('No trips yet'), findsOneWidget);
      expect(find.text('Start trip'), findsOneWidget);
      expect(find.text('THIS WEEK'), findsNothing);
    });

    testWidgets('có chuyến → thẻ tuần + TripTile; bấm → màn chi tiết', (
      tester,
    ) async {
      when(() => bloc.state).thenReturn(
        HistoryState(
          loading: false,
          trips: [trip],
          week: WeekStats.of([trip], today),
        ),
      );
      await pump(tester, page());

      expect(find.text('THIS WEEK'), findsOneWidget);
      expect(find.text('Trip at 08:30'), findsOneWidget);
      expect(find.text('Today · 12.4 km · 24 min'), findsOneWidget);
      expect(find.text('Synced'), findsOneWidget);

      // Hiện lên lần đầu → đọc dữ liệu.
      verify(() => bloc.add(any(that: isA<HistoryRefreshed>()))).called(1);

      await tester.tap(find.text('Trip at 08:30'));
      await tester.pumpAndSettle();
      expect(find.text('detail t1'), findsOneWidget);

      // Quay về từ màn chi tiết → đọc lại.
      GoRouter.of(tester.element(find.text('detail t1'))).pop();
      await tester.pumpAndSettle();
      verify(() => bloc.add(any(that: isA<HistoryRefreshed>()))).called(1);
    });

    testWidgets('tab bị ẩn rồi hiện lại → đọc lại (TickerMode)', (
      tester,
    ) async {
      when(() => bloc.state).thenReturn(const HistoryState(loading: false));
      final enabled = ValueNotifier(true);
      addTearDown(enabled.dispose);
      await pump(
        tester,
        ValueListenableBuilder<bool>(
          valueListenable: enabled,
          builder: (_, on, child) => TickerMode(enabled: on, child: child!),
          child: page(),
        ),
      );
      verify(() => bloc.add(any(that: isA<HistoryRefreshed>()))).called(1);

      enabled.value = false; // chuyển sang tab khác
      await tester.pump();
      verifyNever(() => bloc.add(any(that: isA<HistoryRefreshed>())));

      enabled.value = true; // chọn lại tab Lịch sử
      await tester.pump();
      verify(() => bloc.add(any(that: isA<HistoryRefreshed>()))).called(1);
    });

    testWidgets('bấm nút đồng bộ → HistorySyncRequested', (tester) async {
      when(() => bloc.state)
          .thenReturn(HistoryState(loading: false, trips: [trip]));
      await pump(tester, page());

      await tester.tap(find.byTooltip('Sync now'));
      verify(() => bloc.add(any(that: isA<HistorySyncRequested>()))).called(1);
    });
  });

  group('TripDetailPage', () {
    late _MockDetailCubit cubit;
    setUp(() => cubit = _MockDetailCubit());

    Widget page() => BlocProvider<TripDetailCubit>.value(
      value: cubit,
      child: const TripDetailPage(),
    );

    testWidgets('không có chuyến → thông báo', (tester) async {
      when(() => cubit.state)
          .thenReturn(const TripDetailState(tripLoaded: true));
      await pump(tester, page());

      expect(find.text('Trip not found'), findsOneWidget);
    });

    testWidgets('điểm chỉ còn trên server + mất mạng → giải thích + thử lại', (
      tester,
    ) async {
      when(() => cubit.loadTrack()).thenAnswer((_) async {});
      when(() => cubit.state).thenReturn(
        TripDetailState(
          tripId: 't1',
          trip: trip,
          tripLoaded: true,
          trackLoading: false,
          trackFailure: const NoInternetFailure(),
        ),
      );
      await pump(tester, page());

      expect(find.text('Trip at 08:30'), findsOneWidget);
      expect(find.textContaining('stored on the server'), findsOneWidget);
      expect(find.text('Synced'), findsOneWidget);

      await tester.tap(find.text('Retry'));
      verify(() => cubit.loadTrack()).called(1);
    });

    testWidgets('chưa đồng bộ → "Pending sync" + Thử lại gọi syncNow', (
      tester,
    ) async {
      when(() => cubit.syncNow()).thenAnswer((_) async {});
      when(() => cubit.state).thenReturn(
        TripDetailState(
          tripId: 't1',
          trip: trip.copyWith(synced: false),
          tripLoaded: true,
          trackLoading: false,
          profile: const TrackProfile(route: [], speeds: [], originalCount: 0),
        ),
      );
      await pump(tester, page());

      expect(find.text('Pending sync'), findsOneWidget);
      expect(
        find.text('No route points were recorded for this trip'),
        findsOneWidget,
      );
      await tester.tap(find.text('Retry'));
      verify(() => cubit.syncNow()).called(1);
    });
  });

  setUpAll(() => registerFallbackValue(const HistoryRefreshed()));
}
