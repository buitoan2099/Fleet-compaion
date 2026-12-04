import 'package:fleet_companion/app/app.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/app/di/injection.dart';
import 'package:flutter/material.dart';

Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies(config);
  runApp(const App());
}
