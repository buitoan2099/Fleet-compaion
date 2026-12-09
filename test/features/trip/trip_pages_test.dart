import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/pages/trip_page.dart';
import 'package:fleet_companion/features/trip/pages/trip_recording_page.dart';
import 'package:fleet_companion/features/trip/widgets/elapsed_chip.dart';
import 'package:fleet_companion/features/trip/widgets/trip_map.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:fleet_companion/shared/ui/map/base_map.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:mocktail/mocktail.dart';

class _MockCubit extends MockCubit<TripScreenState> implements TripCubit;

/// Ảnh nền 1×1 trong suốt: test không tải tile qua mạng.
class _NoTiles extends TileProvider {
  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      MemoryImage(_transparentPng);
}

final _transparentPng = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, //
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00, //
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00, //
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49, //
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

final _t0 = DateTime.utc(2026, 12, 9, 8);

TrackPoint _p(int seq, {double? speedMps}) => TrackPoint(
  seq: seq,
  lat: 10 + seq * 0.001,
  lng: 106,
  recordedAt: _t0.add(Duration(seconds: seq * 10)),
  speedMps: speedMps,
);

void main() {
  late _MockCubit cubit;

  setUp(() => cubit = _MockCubit());

  Future<void> pump(
    WidgetTester tester,
    TripScreenState state,
    Widget page,
  ) async {
    when(() => cubit.state).thenReturn(state);
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      BlocProvider<TripCubit>.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: page,
        ),
      ),
    );
    // pump (không pumpAndSettle): chip ĐANG GHI có chấm nhấp nháy lặp mãi.
    await tester.pump();
  }

  group('TripPage (tab)', () {
    testWidgets('không có chuyến → "No active trip" + "Start trip"', (
      tester,
    ) async {
      await pump(tester, const TripScreenState(), const TripPage());

      expect(find.text('No active trip'), findsOneWidget);
      expect(find.text('Start trip'), findsOneWidget);
    });

    testWidgets('đang có chuyến → nút "View current trip"', (tester) async {
      await pump(
        tester,
        TripScreenState(
          status: TripStatus.recording(id: 't1', startedAt: _t0, lastSeq: 0),
        ),
        const TripPage(),
      );

      expect(find.text('View current trip'), findsOneWidget);
      expect(find.text('Start trip'), findsNothing);
    });
  });

  group('TripRecordingPage', () {
    testWidgets('đang ghi: chip đếm giờ, số liệu, nút End trip', (
      tester,
    ) async {
      final points = [_p(1), _p(2, speedMps: 10)];
      await pump(
        tester,
        TripScreenState(
          status: TripStatus.recording(id: 't1', startedAt: _t0, lastSeq: 2),
          points: points,
          metrics: TrackMetrics.of(points, startedAt: _t0),
        ),
        TripRecordingPage(tileProvider: _NoTiles()),
      );

      expect(find.byType(ElapsedChip), findsOneWidget);
      expect(find.textContaining('RECORDING ·'), findsOneWidget);
      expect(find.text('36 km/h', findRichText: true), findsOneWidget);
      expect(find.text('0.1 km', findRichText: true), findsOneWidget);
      expect(find.text('End trip'), findsOneWidget);
    });

    testWidgets('chưa có điểm → chip "Waiting for GPS…", số liệu "–"', (
      tester,
    ) async {
      await pump(
        tester,
        TripScreenState(
          status: TripStatus.recording(id: 't1', startedAt: _t0, lastSeq: 0),
        ),
        TripRecordingPage(tileProvider: _NoTiles()),
      );

      expect(find.text('Waiting for GPS…'), findsOneWidget);
      expect(find.text('– km/h', findRichText: true), findsNWidgets(2));
    });

    testWidgets('gián đoạn: chip "Interrupted" + lý do', (tester) async {
      await pump(
        tester,
        TripScreenState(
          status: TripStatus.interrupted(
            id: 't1',
            startedAt: _t0,
            lastSeq: 3,
            reason: TripInterruptReason.terminated,
          ),
        ),
        TripRecordingPage(tileProvider: _NoTiles()),
      );

      expect(find.text('Interrupted'), findsOneWidget);
      expect(
        find.text(
          'The app was closed while recording. Points recorded before that are kept.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('bấm End trip → hỏi xác nhận; Cancel không dừng', (
      tester,
    ) async {
      await pump(
        tester,
        TripScreenState(
          status: TripStatus.recording(id: 't1', startedAt: _t0, lastSeq: 0),
        ),
        TripRecordingPage(tileProvider: _NoTiles()),
      );

      await tester.tap(find.text('End trip'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('End trip?'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      verifyNever(() => cubit.stop());
    });
  });

  group('TripMap', () {
    Widget map(List<TrackPoint> points) => MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TripMap(
        points: points,
        topLeading: const SizedBox(),
        tileProvider: _NoTiles(),
      ),
    );

    MapCamera camera(WidgetTester tester) =>
        tester.widget<BaseMap>(find.byType(BaseMap)).controller.camera;

    testWidgets('mở màn chưa có điểm → điểm đầu tiên tới thì tự kéo tới', (
      tester,
    ) async {
      await tester.pumpWidget(map(const []));
      await tester.pump();

      await tester.pumpWidget(map([_p(1)]));
      await tester.pump();

      expect(camera(tester).center.latitude, closeTo(_p(1).lat, 1e-9));
    });

    testWidgets('mở màn đã có điểm → giữa bản đồ là điểm cuối', (tester) async {
      await tester.pumpWidget(map([_p(1), _p(2)]));
      await tester.pump();

      expect(camera(tester).center.latitude, closeTo(_p(2).lat, 1e-9));
    });

    testWidgets(
      'không thu nhỏ quá minZoom (tránh vẽ lặp mỗi bản sao thế giới)',
      (tester) async {
        await tester.pumpWidget(map([_p(1)]));
        await tester.pump();

        final controller =
            tester.widget<BaseMap>(find.byType(BaseMap)).controller
              ..move(const LatLng(10, 106), -2);
        await tester.pump();

        expect(controller.camera.zoom, BaseMap.minZoom);
      },
    );

    testWidgets('bấm nút vị trí sau khi thu nhỏ → về điểm cuối, zoom 16', (
      tester,
    ) async {
      await tester.pumpWidget(map([_p(1), _p(2)]));
      await tester.pump();
      tester
          .widget<BaseMap>(find.byType(BaseMap))
          .controller
          .move(const LatLng(0, 0), 5);
      await tester.pump();

      await tester.tap(find.byType(IconSquareButton));
      await tester.pump();

      expect(camera(tester).center.latitude, closeTo(_p(2).lat, 1e-9));
      expect(camera(tester).zoom, 16);
    });
  });

  group('formatElapsed', () {
    for (final (d, s) in [
      (Duration.zero, '00:00:00'),
      (const Duration(minutes: 24, seconds: 18), '00:24:18'),
      (const Duration(hours: 13, seconds: 5), '13:00:05'),
      (const Duration(seconds: -3), '00:00:00'),
    ]) {
      test('$d → $s', () => expect(formatElapsed(d), s));
    }
  });
}
