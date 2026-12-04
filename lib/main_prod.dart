import 'package:fleet_companion/app/bootstrap.dart';
import 'package:fleet_companion/app/config/app_config.dart';

Future<void> main() =>
    bootstrap(const AppConfig(flavor: Flavor.prod, apiBaseUrl: 'apiBaseUrl'));
