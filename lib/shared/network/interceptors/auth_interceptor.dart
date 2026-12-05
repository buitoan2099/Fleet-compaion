import 'package:dio/dio.dart';
import 'package:fleet_companion/shared/network/contracts/token_provider.dart';

/// Gắn access token vào mọi request; gặp 401 → làm mới rồi gửi lại **một lần**.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens, this._retryDio);

  final TokenProvider _tokens;

  final Dio _retryDio;

  static const _retriedKey = 'auth_retried';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokens.accessToken;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    if (err.response?.statusCode != 401 || options.extra[_retriedKey] == true) {
      handler.next(err);
      return;
    }

    final token = await _tokens.refreshAccessToken(
      failedAccessToken: _bearer(options),
    );
    if (token == null) {
      handler.next(err);
      return;
    }

    options
      ..headers['Authorization'] = 'Bearer $token'
      ..extra[_retriedKey] = true;
    try {
      handler.resolve(await _retryDio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  static String? _bearer(RequestOptions options) {
    final header = options.headers['Authorization'];
    return header is String && header.startsWith('Bearer ')
        ? header.substring(7)
        : null;
  }
}
