import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fleet_companion/shared/network/contracts/token_provider.dart';
import 'package:fleet_companion/shared/network/interceptors/auth_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockTokens extends Mock implements TokenProvider;

/// Server giả: chỉ nhận `Bearer valid`, còn lại 401. Ghi lại header đã nhận.
class _FakeAdapter implements HttpClientAdapter {
  final received = <String?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final auth = options.headers['Authorization'] as String?;
    received.add(auth);
    final ok = auth == 'Bearer valid';
    return ResponseBody.fromString(
      jsonEncode(ok ? {'ok': true} : {'error': 'unauthorized'}),
      ok ? 200 : 401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _MockTokens tokens;
  late _FakeAdapter adapter;
  late Dio dio;

  setUp(() {
    tokens = _MockTokens();
    adapter = _FakeAdapter();
    final retryDio = Dio()..httpClientAdapter = adapter;
    dio = Dio()
      ..httpClientAdapter = adapter
      ..interceptors.add(AuthInterceptor(tokens, retryDio));
  });

  test('gắn access token vào request', () async {
    when(() => tokens.accessToken).thenReturn('valid');

    final res = await dio.get<dynamic>('/me');

    expect(res.statusCode, 200);
    expect(adapter.received, ['Bearer valid']);
  });

  test('401 → refresh → gửi lại với token mới', () async {
    when(() => tokens.accessToken).thenReturn('expired');
    when(() => tokens.refreshAccessToken(failedAccessToken: 'expired'))
        .thenAnswer((_) async => 'valid');

    final res = await dio.get<dynamic>('/me');

    expect(res.statusCode, 200);
    expect(adapter.received, ['Bearer expired', 'Bearer valid']);
  });

  test('refresh thất bại → trả lỗi 401 gốc', () async {
    when(() => tokens.accessToken).thenReturn('expired');
    when(
      () => tokens.refreshAccessToken(
        failedAccessToken: any(named: 'failedAccessToken'),
      ),
    ).thenAnswer((_) async => null);

    await expectLater(
      dio.get<dynamic>('/me'),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          401,
        ),
      ),
    );
    expect(adapter.received, hasLength(1));
  });

  test('gửi lại vẫn 401 → không refresh lần hai (không lặp vô hạn)', () async {
    when(() => tokens.accessToken).thenReturn('expired');
    when(
      () => tokens.refreshAccessToken(
        failedAccessToken: any(named: 'failedAccessToken'),
      ),
    ).thenAnswer((_) async => 'still-bad');

    await expectLater(dio.get<dynamic>('/me'), throwsA(isA<DioException>()));

    verify(
      () => tokens.refreshAccessToken(
        failedAccessToken: any(named: 'failedAccessToken'),
      ),
    ).called(1);
    expect(adapter.received, ['Bearer expired', 'Bearer still-bad']);
  });
}
