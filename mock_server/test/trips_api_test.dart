import 'dart:convert';

import 'package:mock_server/faults.dart';
import 'package:mock_server/trips_api.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

/// Gọi thẳng handler, không mở cổng. Chủ request = header `x-user` (bỏ qua auth thật).
void main() {
  late Handler handler;

  Handler build({Middleware? middleware}) {
    final api = TripsApi(ownerOf: (r) => r.headers['x-user']);
    final pipeline = middleware == null
        ? const Pipeline()
        : const Pipeline().addMiddleware(middleware);
    return pipeline.addHandler(api.router.call);
  }

  setUp(() => handler = build());

  Future<(int, Map<String, dynamic>)> call(
    String method,
    String path, {
    Object? body,
    String? user = 'u1',
  }) async {
    final res = await handler(
      Request(
        method,
        Uri.parse('http://localhost$path'),
        body: body == null ? null : jsonEncode(body),
        headers: {'x-user': ?user},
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

  Map<String, Object?> trip({String status = 'recording'}) => {
    'startedAt': '2026-12-09T08:00:00Z',
    'status': status,
  };

  List<Map<String, Object?>> points(Iterable<int> seqs) => [
    for (final s in seqs) {'seq': s, 'lat': 10.0, 'lng': 106.0, 't': s * 1000},
  ];

  test('chưa đăng nhập → 401', () async {
    final (status, _) = await call(
      'PUT',
      '/trips/t1',
      body: trip(),
      user: null,
    );
    expect(status, 401);
  });

  test('PUT /trips gửi lại → cùng một chuyến', () async {
    await call('PUT', '/trips/t1', body: trip());
    final (status, body) = await call(
      'PUT',
      '/trips/t1',
      body: trip(status: 'finished'),
    );
    expect(status, 200);
    expect(body['status'], 'finished');
    final (_, list) = await call('GET', '/trips');
    expect(list['trips'], hasLength(1));
  });

  test('pausedMs: lưu và trả lại; thiếu → 0', () async {
    final (_, none) = await call('PUT', '/trips/t1', body: trip());
    expect(none['pausedMs'], 0);
    final (_, body) = await call(
      'PUT',
      '/trips/t1',
      body: {...trip(), 'pausedMs': 90000},
    );
    expect(body['pausedMs'], 90000);
  });

  test('điểm trước khi có chuyến → 404', () async {
    final (status, _) = await call(
      'PUT',
      '/trips/t1/points',
      body: {
        'points': points([1]),
      },
    );
    expect(status, 404);
  });

  test('gửi lại cùng lô → không trùng, ackSeq giữ nguyên', () async {
    await call('PUT', '/trips/t1', body: trip());
    final batch = {
      'points': points([1, 2, 3]),
    };
    final (_, first) = await call('PUT', '/trips/t1/points', body: batch);
    final (_, again) = await call('PUT', '/trips/t1/points', body: batch);
    expect(first['ackSeq'], 3);
    expect(again['ackSeq'], 3);
    final (_, stored) = await call('GET', '/trips/t1/points');
    expect(stored['count'], 3);
  });

  test('ackSeq chỉ tính phần liền mạch từ 1', () async {
    await call('PUT', '/trips/t1', body: trip());
    final (_, gap) = await call(
      'PUT',
      '/trips/t1/points',
      body: {
        'points': points([1, 2, 5]),
      },
    );
    expect(gap['ackSeq'], 2);
    final (_, filled) = await call(
      'PUT',
      '/trips/t1/points',
      body: {
        'points': points([3, 4]),
      },
    );
    expect(filled['ackSeq'], 5);
  });

  test('chuyến của người khác → 403', () async {
    await call('PUT', '/trips/t1', body: trip());
    final (status, _) = await call(
      'PUT',
      '/trips/t1',
      body: trip(),
      user: 'u2',
    );
    expect(status, 403);
  });

  test('FAIL_RATE: lỗi trước khi xử lý → không ghi gì', () async {
    final api = TripsApi(ownerOf: (r) => r.headers['x-user']);
    handler = const Pipeline()
        .addMiddleware(faults(failRate: 1))
        .addHandler(api.router.call);
    final (status, _) = await call('PUT', '/trips/t1', body: trip());
    expect(status, 500);
    handler = api.router.call;
    final (_, list) = await call('GET', '/trips');
    expect(list['trips'], isEmpty);
  });

  test('ACK_LOSS: trả 502 nhưng server đã ghi (client gửi lại → không trùng nhờ seq)', () async {
    final api = TripsApi(ownerOf: (r) => r.headers['x-user']);
    handler = const Pipeline()
        .addMiddleware(faults(ackLossRate: 1))
        .addHandler(api.router.call);
    await call('PUT', '/trips/t1', body: trip());
    await call(
      'PUT',
      '/trips/t1/points',
      body: {
        'points': points([1, 2]),
      },
    );
    handler = api.router.call;
    final (_, stored) = await call('GET', '/trips/t1/points');
    expect(stored['ackSeq'], 2);
  });
}
