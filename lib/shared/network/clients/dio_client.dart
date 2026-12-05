import 'package:dio/dio.dart';

/// Tạo Dio với cấu hình chung của app. Không bọc Dio thành lớp riêng:
/// nơi dùng gọi thẳng API của Dio, lỗi đổi sang `Failure` bằng `guardApi`.
abstract final class DioClient {
  /// Tên đăng ký DI của Dio **trần** (không có `AuthInterceptor`): dùng cho
  /// `/auth/*` và để gửi lại request sau khi làm mới token.
  static const bareName = 'bareDio';

  static Dio create({
    required String baseUrl,
    List<Interceptor> interceptors = const [],
  }) => Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30),
    ),
  )..interceptors.addAll(interceptors);
}
