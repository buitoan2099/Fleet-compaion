import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/bootstrap.dart';

Future<void> main() =>
    bootstrap(const AppConfig(flavor: Flavor.prod, apiBaseUrl: 'apiBaseUrl'));
