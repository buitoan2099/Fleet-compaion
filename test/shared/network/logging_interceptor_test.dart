import 'package:fleet_companion/shared/network/interceptors/logging_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('che header nhạy cảm, không phân biệt hoa thường', () {
    expect(
      LoggingInterceptor.redactHeaders({
        'Authorization': 'Bearer abc',
        'content-type': 'application/json',
      }),
      {'Authorization': '***', 'content-type': 'application/json'},
    );
  });

  test('che mật khẩu và token ở mọi tầng Map / List', () {
    expect(
      LoggingInterceptor.redact({
        'phone': '0901234567',
        'password': '123456',
        'session': {
          'accessToken': 'a',
          'refreshToken': 'r',
          'user': {'name': 'An'},
        },
        'items': [
          {'token': 't', 'id': 1},
        ],
      }),
      {
        'phone': '0901234567',
        'password': '***',
        'session': {
          'accessToken': '***',
          'refreshToken': '***',
          'user': {'name': 'An'},
        },
        'items': [
          {'token': '***', 'id': 1},
        ],
      },
    );
  });

  test('body không phải Map / List giữ nguyên', () {
    expect(LoggingInterceptor.redact('ok'), 'ok');
    expect(LoggingInterceptor.redact(null), isNull);
  });
}
