import 'dart:io';

import 'package:fleet_companion/app/bootstrap.dart';
import 'package:fleet_companion/app/config/app_config.dart';

/// Chạy trên máy thật: flutter run --dart-define=API_URL=http://192.168.x.x:8081
const _apiOverride = String.fromEnvironment('API_URL');

Future<void> main() => bootstrap(
  AppConfig(
    flavor: Flavor.dev,
    apiBaseUrl: _apiOverride.isNotEmpty
        ? _apiOverride
        :
          // Android emulator gọi máy Mac qua 10.0.2.2, iOS simulator dùng localhost
          Platform.isAndroid
        ? 'http://10.0.2.2:8081'
        : 'http://localhost:8081',
  ),
);
