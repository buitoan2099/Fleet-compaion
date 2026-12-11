import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:fleet_companion/app/config/app_config.dart';
import 'package:fleet_companion/modules/alert/alert.dart';
import 'package:fleet_companion/shared/database/app_database.dart';
import 'package:fleet_companion/shared/network/clients/dio_client.dart';
import 'package:fleet_companion/shared/network/contracts/token_provider.dart';
import 'package:fleet_companion/shared/network/interceptors/auth_interceptor.dart';
import 'package:fleet_companion/shared/network/interceptors/logging_interceptor.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehicle_link/vehicle_link.dart';

@module
abstract class RegisterModule {
  /// @preResolve: chờ Future xong rồi mới đăng ký, các class khác nhận thẳng SharedPreferences
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  /// Phiên bản app (Cài đặt › Phiên bản). Đọc một lần lúc khởi động – nhanh,
  /// nằm trong lúc splash native còn hiện.
  @preResolve
  Future<PackageInfo> get packageInfo => PackageInfo.fromPlatform();

  /// Dio cho API nghiệp vụ: tự gắn token, gặp 401 thì làm mới rồi gửi lại.
  /// Log chỉ ở dev, đặt sau cùng để thấy cả header Authorization (đã che).
  @lazySingleton
  Dio dio(
    AppConfig config,
    TokenProvider tokens,
    @Named(DioClient.bareName) Dio bare,
  ) => DioClient.create(
    baseUrl: config.apiBaseUrl,
    interceptors: [
      AuthInterceptor(tokens, bare),
      if (config.isDev) LoggingInterceptor(),
    ],
  );

  /// Dio trần cho `/auth/*`, 1 số api ko cần token và để gửi lại request sau khi làm mới token.
  @lazySingleton
  @Named(DioClient.bareName)
  Dio bareDio(AppConfig config) => DioClient.create(
    baseUrl: config.apiBaseUrl,
    interceptors: [if (config.isDev) LoggingInterceptor()],
  );

  /// Token chỉ trên máy
  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  @lazySingleton
  LocalAuthentication get localAuth => LocalAuthentication();

  @lazySingleton
  VehicleLinkClient get vehicleLink => VehicleLinkClient();

  /// SQLite trong thư mục tài liệu của app; mở lười (lần truy vấn đầu).
  @lazySingleton
  AppDatabase get database =>
      AppDatabase(driftDatabase(name: 'fleet_companion'));

  @lazySingleton
  Connectivity get connectivity => Connectivity();

  /// Khoảng chặn cảnh báo trùng: dev 1 phút để thử lại simulator nhanh.
  @Named(AlertDetector.repeatAfterName)
  Duration alertRepeatAfter(AppConfig config) =>
      config.isDev ? AlertDetector.repeatAfterDev : AlertDetector.repeatAfter;
}
