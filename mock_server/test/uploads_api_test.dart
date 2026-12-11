import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:mock_server/faults.dart';
import 'package:mock_server/uploads_api.dart';
import 'package:shelf/shelf.dart';
import 'package:test/test.dart';

/// Gọi thẳng handler, không mở cổng. Chủ request = header `x-user`.
void main() {
  late Directory storage;
  late Handler handler;
  late UploadsApi api;
  late DateTime clock;

  /// File thử 2500 byte, nội dung xác định → hash xác định.
  final file = Uint8List.fromList([for (var i = 0; i < 2500; i++) i % 251]);
  final fileHash = '${sha256.convert(file)}';

  Handler build({
    int? dropAfterBytes,
    int? quotaBytes,
    Middleware? middleware,
    // Test cũ tạo nhiều phiên video cùng sự cố → mặc định nới giới hạn.
    int maxVideos = 100,
    int maxPhotos = 100,
  }) {
    api = UploadsApi(
      ownerOf: (r) => r.headers['x-user'],
      storage: storage,
      chunkSize: 1000,
      quotaBytes: quotaBytes,
      dropAfterBytes: dropAfterBytes,
      sessionTtl: const Duration(hours: 24),
      maxVideosPerIncident: maxVideos,
      maxPhotosPerIncident: maxPhotos,
      now: () => clock,
    );
    final pipeline = middleware == null
        ? const Pipeline()
        : const Pipeline().addMiddleware(middleware);
    return pipeline.addHandler(api.router.call);
  }

  setUp(() async {
    storage = await Directory.systemTemp.createTemp('uploads_test');
    clock = DateTime(2026, 12, 10, 8);
    handler = build();
  });

  tearDown(() => storage.delete(recursive: true));

  Future<Response> send(
    String method,
    String path, {
    Object? json,
    List<int>? bytes,
    Map<String, String> headers = const {},
    String? user = 'u1',
  }) async => handler(
    Request(
      method,
      Uri.parse('http://localhost$path'),
      body: bytes ?? (json == null ? null : jsonEncode(json)),
      headers: {'x-user': ?user, ...headers},
    ),
  );

  Future<Map<String, dynamic>> body(Response r) async {
    final text = await r.readAsString();
    return text.isEmpty ? {} : jsonDecode(text) as Map<String, dynamic>;
  }

  int offsetOf(Response r) => int.parse(r.headers['upload-offset']!);

  Map<String, Object?> createBody({
    String? hash,
    int? size,
    String mime = 'video/mp4',
  }) => {
    'incidentId': 'inc-1',
    'fileName': 'video.mp4',
    'size': size ?? file.length,
    'sha256': hash ?? fileHash,
    'mime': mime,
  };

  Future<String> create({String? hash}) async {
    final r = await send('POST', '/uploads', json: createBody(hash: hash));
    expect(r.statusCode, 200);
    return (await body(r))['uploadId'] as String;
  }

  Future<Response> patch(String id, int offset, List<int> bytes) => send(
    'PATCH',
    '/uploads/$id',
    bytes: bytes,
    headers: {'upload-offset': '$offset'},
  );

  /// Gửi cả file theo chunk 1000 byte từ offset của server.
  Future<void> uploadAll(String id) async {
    var offset = offsetOf(await send('HEAD', '/uploads/$id'));
    while (offset < file.length) {
      final end = (offset + 1000).clamp(0, file.length);
      final r = await patch(id, offset, file.sublist(offset, end));
      expect(r.statusCode, 204);
      offset = offsetOf(r);
    }
  }

  File partOf(String id) => File('${storage.path}/uploads/$id.part');

  group('tạo phiên', () {
    test('chưa đăng nhập → 401', () async {
      final r = await send('POST', '/uploads', json: createBody(), user: null);
      expect(r.statusCode, 401);
    });

    test('trả uploadId, offset 0, chunkSize; gửi lại → cùng phiên', () async {
      final first = await body(
        await send('POST', '/uploads', json: createBody()),
      );
      expect(first['offset'], 0);
      expect(first['chunkSize'], 1000);
      expect(first['state'], 'uploading');

      await patch(first['uploadId'] as String, 0, file.sublist(0, 1000));
      final again = await body(
        await send('POST', '/uploads', json: createBody()),
      );

      expect(again['uploadId'], first['uploadId']);
      expect(again['offset'], 1000, reason: 'phiên cũ giữ offset hiện tại');
    });

    test('người khác cùng hash → phiên riêng', () async {
      final mine = await create();
      final r = await send('POST', '/uploads', json: createBody(), user: 'u2');
      expect((await body(r))['uploadId'], isNot(mine));
    });

    test('dữ liệu sai → 400; incidentId có "../" → 400', () async {
      for (final bad in [
        {...createBody(), 'sha256': 'abc'},
        {...createBody(), 'size': 0},
        {...createBody(), 'incidentId': '../etc'},
      ]) {
        final r = await send('POST', '/uploads', json: bad);
        expect(r.statusCode, 400, reason: '$bad');
      }
    });

    test('quá lớn → 413', () async {
      final r = await send('POST', '/uploads', json: createBody(size: 3 << 30));
      expect(r.statusCode, 413);
    });
  });

  group('giới hạn tổng dung lượng', () {
    // Đủ chỗ cho đúng một file thử.
    setUp(() => handler = build(quotaBytes: file.length + 100));

    test('phiên mới vượt quota → 507 storage_full', () async {
      await create();
      final r = await send('POST', '/uploads', json: createBody(), user: 'u2');
      expect(r.statusCode, 507);
      expect((await body(r))['error'], 'storage_full');
    });

    test('gửi lại phiên đã có không bị chặn', () async {
      final id = await create();
      final again = await send('POST', '/uploads', json: createBody());
      expect(again.statusCode, 200);
      expect((await body(again))['uploadId'], id);
    });

    test('phiên hết hạn nhả chỗ', () async {
      await create();
      clock = clock.add(const Duration(hours: 25));
      final r = await send('POST', '/uploads', json: createBody(), user: 'u2');
      expect(r.statusCode, 200);
    });

    test('file đã xác minh vẫn chiếm chỗ', () async {
      final id = await create();
      await uploadAll(id);
      await send('POST', '/uploads/$id/complete');
      clock = clock.add(const Duration(days: 30));
      final r = await send('POST', '/uploads', json: createBody(), user: 'u2');
      expect(r.statusCode, 507);
    });
  });

  group('PATCH / HEAD', () {
    test('đúng offset → 204, offset tăng; HEAD trả offset server', () async {
      final id = await create();

      final r = await patch(id, 0, file.sublist(0, 1000));

      expect(r.statusCode, 204);
      expect(offsetOf(r), 1000);
      final head = await send('HEAD', '/uploads/$id');
      expect(offsetOf(head), 1000);
      expect(head.headers['upload-length'], '${file.length}');
    });

    test('gửi lại chunk đã có (offset cũ) → 409, không ghi trùng', () async {
      final id = await create();
      await patch(id, 0, file.sublist(0, 1000));

      final r = await patch(id, 0, file.sublist(0, 1000));

      expect(r.statusCode, 409);
      expect(offsetOf(r), 1000);
      expect(await partOf(id).length(), 1000);
    });

    test('thiếu header Upload-Offset → 400', () async {
      final id = await create();
      final r = await send('PATCH', '/uploads/$id', bytes: [1, 2, 3]);
      expect(r.statusCode, 400);
    });

    test('phiên của người khác / không có → 404', () async {
      final id = await create();
      expect((await send('HEAD', '/uploads/$id', user: 'u2')).statusCode, 404);
      expect((await send('HEAD', '/uploads/nope')).statusCode, 404);
    });

    test('body dài hơn phần còn thiếu → chỉ ghi tới đủ kích thước', () async {
      final id = await create();
      await patch(id, 0, file.sublist(0, 2000));

      final r = await patch(id, 2000, [...file.sublist(2000), 9, 9, 9]);

      expect(offsetOf(r), file.length);
      expect(await partOf(id).length(), file.length);
    });

    test('hai PATCH cùng lúc → một cái 409, file không hỏng', () async {
      final id = await create();
      // Body stream chưa đóng: PATCH đầu đang "ghi dở".
      final slow = StreamController<List<int>>();
      final first = handler(
        Request(
          'PATCH',
          Uri.parse('http://localhost/uploads/$id'),
          body: slow.stream,
          headers: {'x-user': 'u1', 'upload-offset': '0'},
        ),
      );
      slow.add(file.sublist(0, 500));
      await pumpEventQueue();

      final second = await patch(id, 0, file.sublist(0, 1000));
      expect(second.statusCode, 409);

      slow.add(file.sublist(500, 1000));
      await slow.close();
      expect((await first).statusCode, 204);
      expect(await partOf(id).readAsBytes(), file.sublist(0, 1000));
    });
  });

  group('đứt giữa chunk (DROP_AFTER_BYTES)', () {
    test(
      'mỗi PATCH ghi một phần rồi 500 → tải tiếp từ offset vẫn xong',
      () async {
        handler = build(dropAfterBytes: 300);
        final id = await create();

        final r = await patch(id, 0, file.sublist(0, 1000));
        expect(r.statusCode, 500);
        final head = await send('HEAD', '/uploads/$id');
        expect(offsetOf(head), 300, reason: 'phần đã nhận vẫn tính');

        // Client hỏi offset rồi gửi tiếp, lặp tới khi đủ.
        var offset = offsetOf(head);
        var requests = 1;
        while (offset < file.length) {
          final end = (offset + 1000).clamp(0, file.length);
          await patch(id, offset, file.sublist(offset, end));
          offset = offsetOf(await send('HEAD', '/uploads/$id'));
          requests++;
        }
        expect(requests, 9); // 2500 / 300 → 9 lần
        expect(
          await partOf(id).length(),
          file.length,
          reason: 'offset lấy từ độ dài file trên đĩa',
        );
        final done = await send('POST', '/uploads/$id/complete');
        expect((await body(done))['state'], 'verified');
      },
    );
  });

  group('mất phản hồi (ACK_LOSS)', () {
    test(
      'server đã ghi, client nhận 502 → gửi lại 409 → HEAD → tiếp',
      () async {
        var lose = true;
        handler = build(
          middleware: (inner) => (request) async {
            final response = await inner(request);
            if (request.method == 'PATCH' && lose) {
              lose = false;
              return Response(502);
            }
            return response;
          },
        );
        final id = await create();

        expect((await patch(id, 0, file.sublist(0, 1000))).statusCode, 502);
        final retry = await patch(id, 0, file.sublist(0, 1000));
        expect(retry.statusCode, 409);
        expect(offsetOf(retry), 1000);

        await uploadAll(id);
        final done = await send('POST', '/uploads/$id/complete');
        expect(done.statusCode, 200);
        expect(await partOf(id).exists(), isFalse);
      },
    );

    test('faults() áp cho /uploads', () async {
      handler = build(
        middleware: faults(failRate: 1, paths: const ['uploads']),
      );
      final r = await send('POST', '/uploads', json: createBody());
      expect(r.statusCode, 500);
    });
  });

  group('complete', () {
    test('thiếu byte → 409 + offset', () async {
      final id = await create();
      await patch(id, 0, file.sublist(0, 1000));

      final r = await send('POST', '/uploads/$id/complete');

      expect(r.statusCode, 409);
      expect(offsetOf(r), 1000);
    });

    test(
      'đủ + đúng hash → verified, file ở evidence/<incident>/<sha>.mp4',
      () async {
        final id = await create();
        await uploadAll(id);

        final r = await send('POST', '/uploads/$id/complete');

        expect(r.statusCode, 200);
        expect((await body(r))['state'], 'verified');
        final saved = File('${storage.path}/evidence/inc-1/$fileHash.mp4');
        expect(await saved.readAsBytes(), file);
        // Gọi lại / PATCH sau khi xong → vẫn ổn (idempotent).
        expect((await send('POST', '/uploads/$id/complete')).statusCode, 200);
        expect((await patch(id, 0, [1])).statusCode, 204);
      },
    );

    test('hash lệch → 422, offset về 0, tải lại được', () async {
      final wrong = '${sha256.convert([1, 2, 3])}';
      final id = await create(hash: wrong);
      await uploadAll(id);

      final r = await send('POST', '/uploads/$id/complete');

      expect(r.statusCode, 422);
      expect((await body(r))['error'], 'sha256_mismatch');
      expect(offsetOf(await send('HEAD', '/uploads/$id')), 0);
    });

    test('danh sách bằng chứng chỉ có file đã xác minh của mình', () async {
      final done = await create();
      await uploadAll(done);
      await send('POST', '/uploads/$done/complete');
      await create(hash: '${sha256.convert([7])}'); // chưa xong

      final mine = await body(await send('GET', '/incidents/inc-1/evidence'));
      final other = await body(
        await send('GET', '/incidents/inc-1/evidence', user: 'u2'),
      );

      expect(mine['evidence'], hasLength(1));
      expect(other['evidence'], isEmpty);
    });
  });

  group('sự cố', () {
    Map<String, Object?> incident({String note = ''}) => {
      'type': 'dtc',
      'occurredAt': '2026-12-10T08:00:00Z',
      'tripId': 't1',
      'note': note,
    };

    test('PUT gửi lại → ghi đè, người khác → 403', () async {
      await send('PUT', '/incidents/inc-1', json: incident());
      final r = await send(
        'PUT',
        '/incidents/inc-1',
        json: incident(note: 'phanh gấp'),
      );
      expect(r.statusCode, 200);
      expect((await body(r))['note'], 'phanh gấp');

      final other = await send(
        'PUT',
        '/incidents/inc-1',
        json: incident(),
        user: 'u2',
      );
      expect(other.statusCode, 403);
    });

    test('thiếu type / occurredAt → 400', () async {
      final r = await send('PUT', '/incidents/inc-1', json: {'type': 'x'});
      expect(r.statusCode, 400);
    });
  });

  group('phiên hết hạn', () {
    test(
      'bỏ quá TTL → 404 upload_expired, xoá .part; tạo lại → phiên mới từ 0',
      () async {
        final id = await create();
        await patch(id, 0, file.sublist(0, 1000));

        clock = clock.add(const Duration(hours: 25));
        final head = await send('HEAD', '/uploads/$id');
        expect(head.statusCode, 404);
        expect((await body(head))['error'], 'upload_expired');
        expect(await partOf(id).exists(), isFalse);

        final again = await send('POST', '/uploads', json: createBody());
        final created = await body(again);
        expect(created['uploadId'], isNot(id));
        expect(created['offset'], 0);
        expect((await send('HEAD', '/uploads/$id')).statusCode, 404);
      },
    );

    test('mỗi request hợp lệ gia hạn phiên', () async {
      final id = await create();
      clock = clock.add(const Duration(hours: 23));
      expect((await send('HEAD', '/uploads/$id')).statusCode, 200);
      clock = clock.add(const Duration(hours: 23));
      expect((await send('HEAD', '/uploads/$id')).statusCode, 200);
    });

    test('tạo phiên mới dọn luôn phiên bị bỏ của người khác', () async {
      final id = await create();
      clock = clock.add(const Duration(hours: 25));
      await send('POST', '/uploads', json: createBody(), user: 'u2');
      expect(await partOf(id).exists(), isFalse);
    });

    test('file đã xác minh không hết hạn', () async {
      final id = await create();
      await uploadAll(id);
      await send('POST', '/uploads/$id/complete');

      clock = clock.add(const Duration(days: 30));
      final done = await send('POST', '/uploads/$id/complete');
      expect((await body(done))['state'], 'verified');
      final list = await send('GET', '/incidents/inc-1/evidence');
      expect((await body(list))['evidence'], hasLength(1));
    });
  });

  test(
    'removeOrphanParts xoá .part không thuộc phiên nào, giữ phiên đang tải',
    () async {
      final id = await create();
      final orphan = File('${storage.path}/uploads/old.part');
      await orphan.writeAsBytes([1, 2, 3]);

      expect(await api.removeOrphanParts(), 1);
      expect(await orphan.exists(), isFalse);
      expect(await partOf(id).exists(), isTrue);
    },
  );

  group('sự cố: xem, xoá, giới hạn', () {
    String hashOf(int n) => n.toRadixString(16).padLeft(64, '0');

    Future<void> putIncident() async {
      final r = await send(
        'PUT',
        '/incidents/inc-1',
        json: {'type': 'other', 'occurredAt': '2026-12-11T08:00:00Z'},
      );
      expect(r.statusCode, 200);
    }

    test('GET /incidents/<id>: thông tin + file đã xác minh', () async {
      await putIncident();
      final id = await create();
      await uploadAll(id);
      expect((await send('POST', '/uploads/$id/complete')).statusCode, 200);

      final r = await send('GET', '/incidents/inc-1');
      expect(r.statusCode, 200);
      final b = await body(r);
      expect(b['type'], 'other');
      expect(b.containsKey('owner'), isFalse);
      expect((b['evidence'] as List).single['uploadId'], id);
    });

    test('GET sự cố chưa có / của người khác → 404', () async {
      expect((await send('GET', '/incidents/none')).statusCode, 404);
      await putIncident();
      expect(
        (await send('GET', '/incidents/inc-1', user: 'u2')).statusCode,
        404,
      );
    });

    test(
      'DELETE: xoá phiên + file trên ổ; gọi lại 404; thêm lại → phiên mới',
      () async {
        await putIncident();
        final id = await create();
        await uploadAll(id);
        await send('POST', '/uploads/$id/complete');
        final files = storage
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.contains('/evidence/'))
            .toList();
        expect(files, hasLength(1));

        final r = await send('DELETE', '/incidents/inc-1/evidence/$id');
        expect(r.statusCode, 204);
        expect(
          (await send('DELETE', '/incidents/inc-1/evidence/$id')).statusCode,
          404,
        );

        final b = await body(await send('GET', '/incidents/inc-1'));
        expect(b['evidence'], isEmpty);
        expect(files.single.existsSync(), isFalse);
        expect((await send('HEAD', '/uploads/$id')).statusCode, 404);

        final again = await create();
        expect(again, isNot(id));
      },
    );

    test('DELETE phiên đang tải dở: xoá .part, nhả dung lượng', () async {
      handler = build(quotaBytes: file.length + 100);
      final id = await create();
      await send(
        'PATCH',
        '/uploads/$id',
        bytes: file.sublist(0, 1000),
        headers: {'upload-offset': '0'},
      );
      expect(await partOf(id).exists(), isTrue);

      expect(
        (await send('DELETE', '/incidents/inc-1/evidence/$id')).statusCode,
        204,
      );
      expect(await partOf(id).exists(), isFalse);
      // Hết quota nếu phiên cũ còn giữ chỗ.
      expect(
        (await send(
          'POST',
          '/uploads',
          json: createBody(),
          user: 'u2',
        )).statusCode,
        200,
      );
    });

    test('DELETE phiên của người khác / sai sự cố → 404', () async {
      final id = await create();
      expect(
        (await send(
          'DELETE',
          '/incidents/inc-1/evidence/$id',
          user: 'u2',
        )).statusCode,
        404,
      );
      expect(
        (await send('DELETE', '/incidents/other/evidence/$id')).statusCode,
        404,
      );
    });

    test('giới hạn 1 video + 3 ảnh; file đã xoá không tính', () async {
      handler = build(maxVideos: 1, maxPhotos: 3);
      final video = await create();
      final r = await send(
        'POST',
        '/uploads',
        json: createBody(hash: hashOf(1)),
      );
      expect(r.statusCode, 409);
      expect((await body(r))['error'], 'evidence_limit');

      for (var i = 0; i < 3; i++) {
        final photo = await send(
          'POST',
          '/uploads',
          json: createBody(hash: hashOf(10 + i), mime: 'image/jpeg'),
        );
        expect(photo.statusCode, 200);
      }
      final fourth = await send(
        'POST',
        '/uploads',
        json: createBody(hash: hashOf(20), mime: 'image/jpeg'),
      );
      expect(fourth.statusCode, 409);

      // Gửi lại đúng video cũ → trả phiên cũ, không bị chặn.
      expect(await create(), video);

      await send('DELETE', '/incidents/inc-1/evidence/$video');
      expect(
        (await send(
          'POST',
          '/uploads',
          json: createBody(hash: hashOf(2)),
        )).statusCode,
        200,
      );
    });
  });
}
