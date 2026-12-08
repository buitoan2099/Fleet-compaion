import 'package:bloc_test/bloc_test.dart';
import 'package:fleet_companion/features/settings/bloc/settings_cubit.dart';
import 'package:fleet_companion/features/settings/pages/settings_page.dart';
import 'package:fleet_companion/features/settings/widgets/app_switch.dart';
import 'package:fleet_companion/l10n/gen/app_localizations.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_cubit.dart';
import 'package:fleet_companion/shared/preferences/bloc/app_state.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAppCubit extends MockCubit<AppState> implements AppCubit;

class _MockSettingsCubit extends MockCubit<SettingsState>
    implements SettingsCubit;

void main() {
  late _MockAppCubit app;
  late _MockSettingsCubit settings;

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  setUp(() {
    app = _MockAppCubit();
    settings = _MockSettingsCubit();
    when(() => app.state).thenReturn(const AppState());
    when(() => app.setLocale(any())).thenAnswer((_) async {});
    when(() => app.setThemeMode(any())).thenAnswer((_) async {});
    when(
      () => settings.state,
    ).thenReturn(const SettingsState(biometricKind: BiometricKind.fingerprint));
  });

  Future<void> pump(WidgetTester tester) async {
    // Màn cao để mọi dòng và cả sheet nằm trong khung.
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<AppCubit>.value(value: app),
          BlocProvider<SettingsCubit>.value(value: settings),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SettingsPage(version: '1.0.0 (dev)'),
        ),
      ),
    );
  }

  testWidgets('hiện các nhóm và giá trị hiện tại', (tester) async {
    await pump(tester);
    expect(find.text('APP'), findsOneWidget);
    expect(find.text('SECURITY'), findsOneWidget);
    expect(find.text('Vehicle data source'), findsOneWidget);
    expect(find.text('System default'), findsOneWidget); // ngôn ngữ
    expect(find.text('System'), findsOneWidget); // giao diện
    // Đăng xuất là nút riêng, không nằm trong nhóm.
    expect(find.widgetWithText(OutlinedButton, 'Sign out'), findsOneWidget);
    expect(find.byType(AppSwitch), findsOneWidget); // sinh trắc học
    expect(find.text('Version'), findsOneWidget);
    expect(find.text('1.0.0 (dev)'), findsOneWidget);
    expect(find.text('Not connected'), findsOneWidget); // nguồn xe
  });

  testWidgets('đang nối Simulator → dòng nguồn xe hiện "Simulator"', (
    tester,
  ) async {
    when(() => settings.state).thenReturn(
      const SettingsState(vehicleSource: VehicleSourceType.simulator),
    );
    await pump(tester);
    expect(find.text('Simulator'), findsOneWidget);
  });

  testWidgets('Ngôn ngữ → sheet có ví dụ định dạng; chọn English + Áp dụng', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();

    expect(find.text('Tiếng Việt'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    // Ví dụ tạo bằng NumberFormat / DateFormat thật của từng locale.
    expect(find.textContaining('12,4 km'), findsOneWidget);
    expect(find.textContaining('12.4 km'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    verify(() => app.setLocale(const Locale('en'))).called(1);
    expect(find.text('Apply'), findsNothing); // sheet đã đóng
  });

  testWidgets('chọn rồi chạm nền mờ đóng sheet → không đổi', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pump();

    await tester.tapAt(const Offset(20, 20)); // nền mờ phía trên sheet
    await tester.pumpAndSettle();

    expect(find.text('Apply'), findsNothing);
    verifyNever(() => app.setLocale(any()));
  });

  testWidgets('Giao diện → chọn Dark + Áp dụng', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pump();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();

    verify(() => app.setThemeMode(ThemeMode.dark)).called(1);
  });

  testWidgets(
    'máy không có sinh trắc học → ẩn nhóm Bảo mật, vẫn có Đăng xuất',
    (tester) async {
      when(() => settings.state).thenReturn(const SettingsState());
      await pump(tester);
      expect(find.text('SECURITY'), findsNothing);
      expect(find.widgetWithText(OutlinedButton, 'Sign out'), findsOneWidget);
    },
  );

  testWidgets('Đăng xuất → xác nhận → gọi logout', (tester) async {
    when(() => settings.logout()).thenAnswer((_) async {});
    await pump(tester);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Sign out'));
    await tester.pumpAndSettle();
    // Nút xác nhận trong hộp thoại (cùng chữ "Sign out").
    await tester.tap(find.widgetWithText(TextButton, 'Sign out'));
    await tester.pumpAndSettle();
    verify(() => settings.logout()).called(1);
  });
}
