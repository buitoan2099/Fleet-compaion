import 'package:fleet_companion/app/router/trip_notification_opener.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

class _MockTrips extends Mock implements TripRepository;

final _recording = TripStatus.recording(
  id: 't1',
  startedAt: DateTime.utc(2026, 12, 10),
  lastSeq: 0,
);

void main() {
  late _MockTrips trips;
  late GoRouter router;
  late TripNotificationOpener opener;

  GoRoute page(String path) =>
      GoRoute(path: path, builder: (_, _) => Text(path));

  Future<void> pump(
    WidgetTester tester, {
    String initial = '/dashboard',
  }) async {
    router = GoRouter(
      initialLocation: initial,
      routes: [
        page(RoutePaths.splash),
        page(RoutePaths.dashboard),
        page(RoutePaths.tripRecording),
      ],
    );
    opener = TripNotificationOpener(router, trips);
    addTearDown(() {
      opener.dispose();
      router.dispose();
    });
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    opener.start();
    await tester.pumpAndSettle();
  }

  setUp(() {
    trips = _MockTrips();
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(false));
    when(trips.refresh).thenAnswer((_) async => Ok(_recording));
  });

  testWidgets('mở app từ thông báo, có chuyến → mở màn đang ghi', (
    tester,
  ) async {
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(true));

    await pump(tester);

    expect(find.text(RoutePaths.tripRecording), findsOneWidget);
  });

  testWidgets('không bấm thông báo → giữ nguyên màn', (tester) async {
    await pump(tester);

    expect(find.text(RoutePaths.dashboard), findsOneWidget);
    verifyNever(trips.refresh);
  });

  testWidgets('chuyến đã kết thúc → không mở', (tester) async {
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(true));
    when(trips.refresh).thenAnswer((_) async => const Ok(null));

    await pump(tester);

    expect(find.text(RoutePaths.dashboard), findsOneWidget);
  });

  testWidgets('đang ở splash → chờ router đi tiếp rồi mới mở', (tester) async {
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(true));

    await pump(tester, initial: RoutePaths.splash);
    expect(find.text(RoutePaths.splash), findsOneWidget);

    router.go(RoutePaths.dashboard);
    await tester.pumpAndSettle();

    expect(find.text(RoutePaths.tripRecording), findsOneWidget);
    // Yêu cầu chỉ dùng một lần: quay lại không mở thêm.
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text(RoutePaths.dashboard), findsOneWidget);
  });

  testWidgets('quay lại từ nền sau khi bấm thông báo → mở màn', (tester) async {
    await pump(tester);
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(true));

    await opener.check();
    await tester.pumpAndSettle();

    expect(find.text(RoutePaths.tripRecording), findsOneWidget);
  });

  testWidgets('đã ở màn đang ghi → không mở chồng thêm', (tester) async {
    await pump(tester, initial: RoutePaths.tripRecording);
    when(trips.consumeOpenRequest).thenAnswer((_) async => const Ok(true));

    await opener.check();
    await tester.pumpAndSettle();

    expect(router.canPop(), isFalse);
    verifyNever(trips.refresh);
  });
}
