import 'package:fleet_companion/app/app.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockVehicleRepository extends Mock implements VehicleRepository;

/// Smoke test: DI thật + router + theme + l10n dựng được, mở vào Bảng điều khiển.
/// Chỉ thay [VehicleRepository] bằng mock để không gọi xuống native.
void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await configureDependencies(
      const AppConfig(flavor: Flavor.dev, apiBaseUrl: 'http://localhost'),
    );
    final repo = _MockVehicleRepository();
    when(() => repo.connection)
        .thenReturn(const VehicleConnection.disconnected());
    when(
      repo.watchConnection,
    ).thenAnswer((_) => Stream.value(const VehicleConnection.disconnected()));
    getIt
      ..unregister<VehicleRepository>()
      ..registerSingleton<VehicleRepository>(repo);
  });

  tearDown(getIt.reset);

  testWidgets('app starts on the dashboard, not connected', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsWidgets); // tiêu đề + mục điều hướng
    expect(find.text('Connect'), findsOneWidget);
  });
}
