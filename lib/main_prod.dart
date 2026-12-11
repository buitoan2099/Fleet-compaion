import 'package:fleet_companion/app/bootstrap.dart';
import 'package:fleet_companion/app/config/app_config.dart';

/// Build: flutter build apk -t lib/main_prod.dart --dart-define=API_URL=https://…
const _apiUrl = String.fromEnvironment('API_URL');

Future<void> main() {
  // Bản release không có địa chỉ mặc định hợp lệ: thiếu thì dừng ngay lúc mở
  // app, thay vì mọi request đều lỗi mạng khó hiểu.
  if (_apiUrl.isEmpty) {
    throw StateError('Missing --dart-define=API_URL=https://… for prod build');
  }
  return bootstrap(const AppConfig(flavor: Flavor.prod, apiBaseUrl: _apiUrl));
}
