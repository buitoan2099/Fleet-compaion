import 'package:dio/dio.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicle_link/vehicle_link.dart';

@module
abstract class RegisterModule {
  /// @preResolve: chờ Future xong rồi mới đăng ký, các class khác nhận thẳng SharedPreferences
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  Dio dio(AppConfig config) => Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  @lazySingleton
  VehicleLinkClient get vehicleLink => VehicleLinkClient();
}
