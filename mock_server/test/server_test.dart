import 'dart:convert';

import 'package:mock_server/auth_api.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

/// Gọi thẳng handler trong tiến trình test – không mở cổng, chạy song song được.
void main() {
  late DateTime now;
  late AuthApi api;

  setUp(() {
    now = DateTime(2026, 12, 5, 9);
    api = AuthApi(accessTtl: const Duration(minutes: 5), now: () => now);
  });

  Future<(int, Map<String, dynamic>)> call(
    String method,
    String path, {
    Map<String, Object?>? body,
    String? token,
  }) async {
    final res = await api.router.call(
      Request(
        method,
        Uri.parse('http://localhost$path'),
        body: body == null ? null : jsonEncode(body),
        headers: {'authorization': ?token == null ? null : 'Bearer $token'},
      ),
    );
    final text = await res.readAsString();
    return (
      res.statusCode,
      text.isEmpty
          ? <String, dynamic>{}
          : jsonDecode(text) as Map<String, dynamic>,
    );
  }

  Future<Map<String, dynamic>> login() async {
    final (_, body) = await call(
      'POST',
      '/auth/login',
      body: {'phone': '0901234567', 'password': '123456'},
    );
    return body;
  }

  test('login đúng → cặp token + user', () async {
    final body = await login();

    expect(body['accessToken'], isA<String>());
    expect(body['refreshToken'], isA<String>());
    expect(body['expiresIn'], 300);
    expect(body['user'], {
      'id': 'u1',
      'phone': '0901234567',
      'name': 'Nguyễn Văn An',
    });
  });

  test('login sai mật khẩu → 401', () async {
    final (status, body) = await call(
      'POST',
      '/auth/login',
      body: {'phone': '0901234567', 'password': 'sai'},
    );

    expect(status, 401);
    expect(body['error'], 'invalid_credentials');
  });

  test('/me: access token hết hạn → 401', () async {
    final tokens = await login();
    expect(
      (await call('GET', '/me', token: tokens['accessToken'] as String)).$1,
      200,
    );

    now = now.add(const Duration(minutes: 6));

    expect(
      (await call('GET', '/me', token: tokens['accessToken'] as String)).$1,
      401,
    );
  });

  test(
    'refresh xoay vòng: cấp cặp mới, dùng lại token cũ → 401 và huỷ cả phiên',
    () async {
      final first = await login();

      final (status, second) = await call(
        'POST',
        '/auth/refresh',
        body: {'refreshToken': first['refreshToken']},
      );
      expect(status, 200);
      expect(second['refreshToken'], isNot(first['refreshToken']));

      final reuse = await call(
        'POST',
        '/auth/refresh',
        body: {'refreshToken': first['refreshToken']},
      );
      expect(reuse.$1, 401);
      expect(reuse.$2['error'], 'refresh_token_reused');

      // Token mới cũng bị huỷ theo (cùng phiên).
      final after = await call(
        'POST',
        '/auth/refresh',
        body: {'refreshToken': second['refreshToken']},
      );
      expect(after.$1, 401);
    },
  );

  test('logout huỷ refresh token', () async {
    final tokens = await login();

    expect(
      (await call(
        'POST',
        '/auth/logout',
        body: {'refreshToken': tokens['refreshToken']},
      )).$1,
      204,
    );

    final r = await call(
      'POST',
      '/auth/refresh',
      body: {'refreshToken': tokens['refreshToken']},
    );
    expect(r.$1, 401);
  });
}
