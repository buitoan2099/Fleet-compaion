import 'package:fleet_companion/app/app.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockVehicleRepository extends Mock implements VehicleRepository;

class _MockAuthRepository extends Mock implements AuthRepository;

const _user = AuthUser(id: 'u1', phone: '0901234567', name: 'An');

/// Smoke test: DI thật + router + theme + l10n dựng được; đi qua màn splash.
/// Chỉ thay [VehicleRepository], [AuthRepository] bằng mock (không gọi native,
/// không gọi mạng).
void main() {
  late _MockAuthRepository auth;

  void sessionIs(AuthSession session) {
    when(() => auth.session).thenReturn(session);
    when(auth.watchSession).thenAnswer((_) => Stream.value(session));
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'Fleet Companion',
      packageName: 'com.example.fleet_companion',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    await configureDependencies(
      const AppConfig(flavor: Flavor.dev, apiBaseUrl: 'http://localhost'),
    );
    final repo = _MockVehicleRepository();
    when(() => repo.connection)
        .thenReturn(const VehicleConnection.disconnected());
    when(
      repo.watchConnection,
    ).thenAnswer((_) => Stream.value(const VehicleConnection.disconnected()));
    when(repo.watchTelemetry).thenAnswer((_) => const Stream.empty());
    auth = _MockAuthRepository();
    when(auth.availableBiometric).thenAnswer((_) async => null);
    when(auth.restore).thenAnswer((_) async => const Ok(unit));
    getIt
      ..unregister<VehicleRepository>()
      ..registerSingleton<VehicleRepository>(repo)
      ..unregister<AuthRepository>()
      ..registerSingleton<AuthRepository>(auth);
  });

  tearDown(getIt.reset);

  testWidgets('signed in → dashboard, not connected', (tester) async {
    sessionIs(const AuthSession.signedIn(user: _user));
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsWidgets); // tiêu đề + mục điều hướng
    expect(find.text('Connect'), findsOneWidget);
  });

  testWidgets('signed out → login screen', (tester) async {
    sessionIs(const AuthSession.signedOut());
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('Dashboard'), findsNothing);
    // Mỗi ô có tiêu đề phía trên.
    expect(find.text('Phone number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });

  testWidgets('bấm Sign in → loading toàn app hiện ngay, xong thì ẩn', (
    tester,
  ) async {
    sessionIs(const AuthSession.signedOut());
    when(
      () => auth.login(
        phone: any(named: 'phone'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(seconds: 2));
      return const Err(UnauthorizedFailure());
    });
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), '0901234567');
    await tester.enterText(find.byType(TextField).at(1), '123456');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pump(); // hiện ngay, không chờ
    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CupertinoActivityIndicator), findsNothing);
    // Toast lỗi tự ẩn sau 4 s → chờ cho hết timer.
    await tester.pump(const Duration(seconds: 5));
  });
}
