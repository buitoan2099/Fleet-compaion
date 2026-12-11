import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/dashboard/bloc/dashboard_cubit.dart';
import 'package:fleet_companion/features/dashboard/widgets/live_view.dart';
import 'package:fleet_companion/features/dashboard/widgets/speed_gauge.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDashboardCubit extends MockCubit<DashboardState>
    implements DashboardCubit;

const _info = VehicleInfo(
  vin: 'MHFXW42G8M4000001',
  model: 'Toyota Vios',
  plate: '51H-123.45',
  fuelCapacityL: 42,
);

final _telemetry = Telemetry(
  speedKmh: 42.4,
  rpm: 2160,
  fuelPercent: 61.97,
  coolantC: 80,
  dtcCodes: const [],
  readAt: DateTime(2026, 12, 8, 9),
);

void main() {
  late _MockDashboardCubit cubit;

  setUp(() {
    cubit = _MockDashboardCubit();
    when(() => cubit.disconnect()).thenAnswer((_) async {});
  });

  Future<void> pump(
    WidgetTester tester, {
    required bool lost,
    Telemetry? telemetry,
  }) async {
    // Font test (Ahem) rộng hơn chữ thật; 590 dp vẫn là màn compact (2 cột)
    // nhưng ô số liệu (tỉ lệ cố định) đủ cao cho chữ test.
    tester.view.physicalSize = const Size(1770, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    when(() => cubit.state).thenReturn(
      lost
          ? DashboardState.lost(
              source: VehicleSourceType.simulator,
              info: _info,
              telemetry: telemetry ?? _telemetry,
            )
          : DashboardState.connected(
              source: VehicleSourceType.simulator,
              info: _info,
              telemetry: telemetry ?? _telemetry,
            ),
    );
    await tester.pumpWidget(
      BlocProvider<DashboardCubit>.value(
        value: cubit,
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: LiveView(lost: lost)),
          ),
        ),
      ),
    );
  }

  testWidgets('xe không báo số nào (BLE thiếu PID) → "–", không ẩn ô', (
    tester,
  ) async {
    await pump(
      tester,
      lost: false,
      telemetry: Telemetry(
        speedKmh: null,
        rpm: null,
        fuelPercent: null,
        coolantC: null,
        dtcCodes: const [],
        readAt: DateTime(2026, 12, 8, 9),
      ),
    );

    // Đồng hồ tốc độ (Text) + 3 ô số (Text.rich: "– rpm", "– %", "– °C").
    expect(find.text('–'), findsOneWidget);
    for (final unit in ['rpm', '%', '°C']) {
      expect(find.text('– $unit', findRichText: true), findsOneWidget);
    }
    expect(find.byType(SpeedGauge), findsOneWidget);
  });

  testWidgets('hiện số theo giá trị hiển thị (đã làm tròn)', (tester) async {
    await pump(tester, lost: false);
    expect(find.byType(SpeedGauge), findsOneWidget);
    expect(find.text('42'), findsOneWidget); // 42.4 km/h
    expect(find.text('Limit 120'), findsOneWidget);
    // StatTile ghép số + đơn vị trong một Text.rich.
    expect(find.text('2,160 rpm', findRichText: true), findsOneWidget);
    expect(find.text('62.0 %', findRichText: true), findsOneWidget); // 61.97
    // Mã lỗi: số + "DTC", dòng phụ "không có lỗi".
    expect(find.text('0 DTC', findRichText: true), findsOneWidget);
    expect(find.text('No faults detected'), findsOneWidget);
  });

  testWidgets('có mã lỗi → số mã + mã đầu tiên ở dòng phụ', (tester) async {
    await pump(
      tester,
      lost: false,
      telemetry: _telemetry.copyWith(dtcCodes: ['P0301', 'P0420']),
    );
    expect(find.text('2 DTC', findRichText: true), findsOneWidget);
    expect(find.text('P0301'), findsOneWidget);
  });

  testWidgets('đang kết nối → bấm Ngắt kết nối gọi cubit.disconnect', (
    tester,
  ) async {
    await pump(tester, lost: false);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Disconnect'));
    verify(() => cubit.disconnect()).called(1);
  });

  testWidgets('đang kết nối → chỉ có nút Ngắt, không có Kết nối xe', (
    tester,
  ) async {
    await pump(tester, lost: false);
    expect(find.byType(OutlinedButton), findsOneWidget);
  });

  testWidgets('mất kết nối → chỉ có nút Kết nối xe', (tester) async {
    await pump(tester, lost: true);
    expect(find.text('Disconnect'), findsNothing);
    expect(find.byType(OutlinedButton), findsOneWidget);
  });
}
