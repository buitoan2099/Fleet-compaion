import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

/// Ghi request / response ra log – **chỉ gắn ở flavor dev** (xem `app/di`).
/// Che header và trường nhạy cảm: log dev vẫn có thể bị chụp màn hình / gửi đi.
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({void Function(String line)? log})
    : _log = log ?? ((line) => developer.log(line, name: 'http'));

  final void Function(String line) _log;

  static const _hidden = '***';
  static const _sensitiveHeaders = {'authorization', 'cookie', 'set-cookie'};
  static const _sensitiveFields = {
    'password',
    'accessToken',
    'refreshToken',
    'token',
  };

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _log(
      '→ ${options.method} ${options.uri} '
      'headers=${redactHeaders(options.headers)} body=${redact(options.data)}',
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final o = response.requestOptions;
    _log(
      '← ${response.statusCode} ${o.method} ${o.uri} '
      'body=${redact(response.data)}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final o = err.requestOptions;
    _log(
      '✕ ${err.response?.statusCode ?? err.type.name} ${o.method} ${o.uri} '
      'body=${redact(err.response?.data)}',
    );
    handler.next(err);
  }

  @visibleForTesting
  static Map<String, Object?> redactHeaders(Map<String, dynamic> headers) => {
    for (final MapEntry(:key, :value) in headers.entries)
      key: _sensitiveHeaders.contains(key.toLowerCase()) ? _hidden : value,
  };

  /// Che giá trị của trường nhạy cảm ở mọi tầng Map / List. Body nhị phân
  /// (chunk tải file 1 MB) → chỉ ghi kích thước, không in cả mảng byte.
  @visibleForTesting
  static Object? redact(Object? data) => switch (data) {
    Uint8List() => '<${data.length} bytes>',
    Stream<dynamic>() => '<stream>',
    Map<dynamic, dynamic>() => {
      for (final MapEntry(:key, :value) in data.entries)
        key: _sensitiveFields.contains(key) ? _hidden : redact(value),
    },
    List<dynamic>() => [for (final item in data) redact(item)],
    _ => data,
  };
}
