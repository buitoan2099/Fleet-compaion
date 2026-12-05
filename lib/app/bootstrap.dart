import 'dart:async';

import 'package:fleet_companion/app/app.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/app/di/injection.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/modules/vehicle/vehicle.dart';
import 'package:flutter/material.dart';

Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(config);
  final auth = getIt<AuthRepository>();
  // Đọc phiên đã lưu trước khi dựng UI → router biết ngay vào app hay đăng nhập.
  await auth.restore();
  // Đăng xuất / phiên hết hạn → ngắt xe (người khác có thể dùng máy).
  auth
      .watchSession()
      .where((s) => s is AuthSignedOut)
      .listen((_) => unawaited(getIt<VehicleRepository>().disconnect()));
  runApp(const App());
}
