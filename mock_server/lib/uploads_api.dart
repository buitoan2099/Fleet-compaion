import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

/// Tải file bằng chứng theo chunk, tải tiếp từ offset (giao thức kiểu tus rút gọn).
///
/// - **Server giữ offset**: client hỏi bằng `HEAD`, không tự đoán – đứt giữa
///   chunk hay mất phản hồi thì chỉ server biết đã nhận tới byte nào.
/// - `PATCH` ghi **theo stream** ra `<storage>/uploads/<id>.part`: chunk không
///   nằm hết trong RAM, đứt giữa chừng thì phần đã nhận vẫn còn trên đĩa.
/// - Tạo phiên idempotent theo `(owner, incidentId, sha256)`: gửi lại trả
///   phiên cũ cùng offset hiện tại.
/// - `complete`: server **tự tính** SHA-256 rồi so với hash client khai báo.
///
/// - Offset lấy từ **độ dài `.part` trên đĩa** sau khi `fsync`, không tự cộng
///   dồn: `204` chỉ trả khi byte đã thật sự nằm trên đĩa.
/// - Phiên chưa xác minh, không hoạt động quá [sessionTtl] → xoá phiên + `.part`,
///   client nhận `404` → tạo phiên mới (cùng đường với mất phiên).
///
/// Phiên nằm trong RAM (như [TripsApi]): tắt server → client nhận 404 → tạo
/// phiên mới, tải lại từ 0. `.part` mồ côi dọn bằng [removeOrphanParts] lúc
/// khởi động.
class UploadsApi {
  UploadsApi({
    required this.ownerOf,
    required this.storage,
    this.chunkSize = 1 << 20,
    this.maxSize = 2 << 30,
    this.quotaBytes,
    this.dropAfterBytes,
    this.sessionTtl = const Duration(hours: 24),
    this.maxVideosPerIncident = 1,
    this.maxPhotosPerIncident = 3,
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  /// Chủ của request (số điện thoại) hoặc `null` nếu chưa đăng nhập.
  final String? Function(Request request) ownerOf;

  /// Thư mục lưu file (`uploads/*.part` đang tải, `evidence/<incident>/` đã xác minh).
  final Directory storage;

  /// Kích thước chunk server đề xuất cho client.
  final int chunkSize;

  /// File lớn hơn → `413 file_too_large`.
  final int maxSize;

  /// Tổng dung lượng cho mọi phiên (đang tải tính theo `size` khai báo, vì sẽ
  /// ghi đủ chừng đó). Vượt → `507 storage_full`. `null` = không giới hạn.
  /// Server public: người lạ không làm đầy được ổ đĩa của host.
  final int? quotaBytes;

  /// Thử đứt mạng giữa chunk: mỗi PATCH chỉ ghi tối đa chừng này byte rồi
  /// trả `500 injected_drop` (phần đã ghi vẫn tính vào offset).
  final int? dropAfterBytes;

  /// Phiên chưa xác minh mà không có request nào trong khoảng này → hết hạn.
  final Duration sessionTtl;

  /// Số file tối đa mỗi sự cố, theo loại (`mime` `video/*` hay không). Tính cả
  /// phiên đang tải, không tính file đã xoá. Vượt → `409 evidence_limit`.
  final int maxVideosPerIncident;
  final int maxPhotosPerIncident;

  /// Truyền vào để test tua thời gian (như `AuthApi`).
  final DateTime Function() _now;

  final _uploads = <String, _Upload>{};

  /// `owner|incidentId|sha256` → uploadId.
  final _byKey = <String, String>{};
  final _incidents = <String, Map<String, Object?>>{};

  /// Id do client tạo, dùng làm tên thư mục → chỉ cho ký tự an toàn (không `../`).
  static final _safeId = RegExp(r'^[A-Za-z0-9_-]{1,64}$');
  static final _sha256Hex = RegExp(r'^[0-9a-f]{64}$');
  static final _safeExt = RegExp(r'^\.[A-Za-z0-9]{1,8}$');

  Router get router => Router()
    ..post('/uploads', _create)
    ..head('/uploads/<id>', _head)
    ..patch('/uploads/<id>', _patch)
    ..post('/uploads/<id>/complete', _complete)
    ..put('/incidents/<id>', _putIncident)
    ..get('/incidents/<id>', _getIncident)
    ..get('/incidents/<id>/evidence', _listEvidence)
    ..delete('/incidents/<id>/evidence/<uploadId>', _deleteEvidence);

  /// `POST /uploads {incidentId, fileName, size, sha256, mime?}`
  /// → `{uploadId, offset, chunkSize, state, …}`.
  Future<Response> _create(Request request) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final body = await _json(request);
    final incidentId = body['incidentId'];
    final fileName = body['fileName'];
    final size = body['size'];
    final hash = body['sha256'];
    if (incidentId is! String ||
        !_safeId.hasMatch(incidentId) ||
        fileName is! String ||
        fileName.isEmpty ||
        size is! int ||
        size <= 0 ||
        hash is! String ||
        !_sha256Hex.hasMatch(hash)) {
      return _error(400, 'invalid_upload');
    }
    if (size > maxSize) return _error(413, 'file_too_large');

    // Dọn phiên bị bỏ của mọi người (rẻ: chỉ duyệt map trong RAM).
    await _expireStale();
    final key = _keyOf(owner, incidentId, hash);
    final existing = _uploads[_byKey[key]];
    if (existing != null) {
      existing.lastActivity = _now();
      return _ok(existing.toJson(chunkSize));
    }
    final mime = body['mime'] as String? ?? 'application/octet-stream';
    final video = mime.startsWith('video/');
    final sameKind = _uploads.values.where(
      (u) =>
          u.owner == owner &&
          u.incidentId == incidentId &&
          u.mime.startsWith('video/') == video,
    );
    if (sameKind.length >=
        (video ? maxVideosPerIncident : maxPhotosPerIncident)) {
      return _error(409, 'evidence_limit');
    }
    final quota = quotaBytes;
    if (quota != null && _reservedBytes + size > quota) {
      return _error(507, 'storage_full');
    }

    final upload = _Upload(
      id: _newId(),
      owner: owner,
      incidentId: incidentId,
      fileName: fileName,
      size: size,
      sha256: hash,
      mime: mime,
      lastActivity: _now(),
    );
    final part = _part(upload);
    await part.parent.create(recursive: true);
    await part.writeAsBytes(const []);
    _uploads[upload.id] = upload;
    _byKey[key] = upload.id;
    return _ok(upload.toJson(chunkSize));
  }

  /// `HEAD /uploads/<id>` → header `Upload-Offset`, `Upload-Length`.
  Future<Response> _head(Request request, String id) async =>
      switch (await _find(request, id)) {
        final Response error => error,
        final _Upload u => Response(200, headers: _offsetHeaders(u)),
        _ => _error(500, 'unexpected'),
      };

  /// `PATCH /uploads/<id>` header `Upload-Offset: <n>`, body = bytes từ n.
  /// Lệch offset / đang có PATCH khác → `409` + `Upload-Offset` thật.
  Future<Response> _patch(Request request, String id) async {
    final found = await _find(request, id);
    if (found is Response) return found;
    final u = found as _Upload;
    if (u.verified) return Response(204, headers: _offsetHeaders(u));
    final claimed = int.tryParse(request.headers['upload-offset'] ?? '');
    if (claimed == null) return _error(400, 'missing_upload_offset');
    // Client gửi lại khi request cũ (timeout phía client) vẫn đang ghi → hai
    // luồng cùng append làm hỏng file. Khoá theo phiên: cái sau nhận 409.
    if (claimed != u.offset || u.busy) {
      return Response(
        409,
        body: jsonEncode({'error': 'offset_mismatch'}),
        headers: {..._offsetHeaders(u), 'content-type': 'application/json'},
      );
    }

    u.busy = true;
    var written = 0;
    var dropped = false;
    var broken = false;
    // RandomAccessFile thay cho IOSink: cần `flush()` = fsync, và đọc lại độ dài.
    final raf = await _part(u).open(mode: FileMode.append);
    try {
      await for (final data in request.read()) {
        final room = u.size - u.offset - written;
        var bytes = data.length > room ? data.sublist(0, room) : data;
        final limit = dropAfterBytes;
        if (limit != null && written + bytes.length > limit) {
          bytes = bytes.sublist(0, limit - written);
          dropped = true;
        }
        await raf.writeFrom(bytes);
        written += bytes.length;
        if (dropped || written >= room) break;
      }
    } on Object {
      // Client đứt giữa lúc gửi body: giữ phần đã nhận, offset tăng đúng chừng đó.
      broken = true;
    } finally {
      // `IOSink.flush` chỉ đẩy xuống bộ đệm của hệ điều hành; mất điện thì byte
      // đã báo 204 có thể chưa lên đĩa. `RandomAccessFile.flush` gọi fsync.
      await raf.flush();
      // Offset = độ dài thật trên đĩa, không cộng `written`: ghi lỗi giữa chừng
      // hay bộ đếm sai thì vẫn khớp với file.
      u.offset = await raf.length();
      await raf.close();
      u
        ..busy = false
        ..lastActivity = _now();
    }
    if (dropped) return _error(500, 'injected_drop');
    if (broken) return _error(400, 'incomplete_body');
    return Response(204, headers: _offsetHeaders(u));
  }

  /// `POST /uploads/<id>/complete`: đủ byte → tự tính SHA-256.
  /// Khớp → `200 {state: verified}`; lệch → `422 sha256_mismatch` (xoá phần
  /// đã nhận, offset về 0); thiếu byte / đang PATCH → `409`.
  Future<Response> _complete(Request request, String id) async {
    final found = await _find(request, id);
    if (found is Response) return found;
    final u = found as _Upload;
    if (u.verified) return _ok(u.toJson(chunkSize));
    if (u.offset < u.size || u.busy) {
      return Response(
        409,
        body: jsonEncode({'error': 'upload_incomplete'}),
        headers: {..._offsetHeaders(u), 'content-type': 'application/json'},
      );
    }
    final digest = await sha256.bind(_part(u).openRead()).first;
    if ('$digest' != u.sha256) {
      // Dữ liệu hỏng khi truyền: ghi tiếp vô nghĩa → bỏ, client tải lại từ đầu.
      await _part(u).writeAsBytes(const [], flush: true);
      u.offset = 0;
      return _error(422, 'sha256_mismatch');
    }
    final target = _evidenceFile(u);
    await target.parent.create(recursive: true);
    await _part(u).rename(target.path);
    u.verified = true;
    return _ok(u.toJson(chunkSize));
  }

  /// `PUT /incidents/<id>` – thông tin sự cố; id do client tạo → gửi lại = ghi đè.
  Future<Response> _putIncident(Request request, String id) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    if (!_safeId.hasMatch(id)) return _error(400, 'invalid_incident');
    final body = await _json(request);
    if (body['type'] is! String ||
        DateTime.tryParse('${body['occurredAt']}') == null) {
      return _error(400, 'invalid_incident');
    }
    final existing = _incidents[id];
    if (existing != null && existing['owner'] != owner) {
      return _error(403, 'forbidden');
    }
    final incident = {...body, 'id': id, 'owner': owner};
    _incidents[id] = incident;
    return _ok({...incident}..remove('owner'));
  }

  /// `GET /incidents/<id>/evidence` – file **đã xác minh, chưa xoá** của sự cố.
  Response _listEvidence(Request request, String id) {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    return _ok({'evidence': _visibleEvidence(owner, id)});
  }

  /// `GET /incidents/<id>` – thông tin sự cố + file đã xác minh, chưa xoá.
  /// Chưa có / của người khác → 404 (không để lộ id có tồn tại).
  Response _getIncident(Request request, String id) {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final incident = _incidents[id];
    if (incident == null || incident['owner'] != owner) {
      return _error(404, 'incident_not_found');
    }
    return _ok({
      ...({...incident}..remove('owner')),
      'evidence': _visibleEvidence(owner, id),
    });
  }

  /// `DELETE /incidents/<id>/evidence/<uploadId>` – xoá hẳn: bỏ phiên, xoá
  /// `.part` / file đã xác minh, nhả dung lượng + chỗ trong giới hạn. Gọi lại
  /// → `404` (app coi như đã xoá). Thêm lại đúng file đó → phiên mới từ 0.
  Future<Response> _deleteEvidence(
    Request request,
    String id,
    String uploadId,
  ) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final upload = _uploads[uploadId];
    if (upload == null || upload.owner != owner || upload.incidentId != id) {
      return _error(404, 'upload_not_found');
    }
    await _expire(upload);
    final file = _evidenceFile(upload);
    if (upload.verified && await file.exists()) await file.delete();
    return Response(204);
  }

  List<Map<String, Object?>> _visibleEvidence(String owner, String id) => [
    for (final u in _uploads.values)
      if (u.owner == owner && u.incidentId == id && u.verified)
        u.toJson(chunkSize),
  ];

  /// `_Upload` hoặc `Response` lỗi (401 / 404). Phiên của người khác → 404
  /// (không để lộ là id có tồn tại). Phiên hết hạn → xoá, `404 upload_expired`
  /// (client xử lý như mất phiên: tạo lại). Request hợp lệ gia hạn phiên.
  Future<Object> _find(Request request, String id) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final u = _uploads[id];
    if (u == null || u.owner != owner) return _error(404, 'upload_not_found');
    if (_isStale(u)) {
      await _expire(u);
      return _error(404, 'upload_expired');
    }
    u.lastActivity = _now();
    return u;
  }

  /// Đã xác minh → là bằng chứng, không bao giờ hết hạn. Đang PATCH → không xoá
  /// dưới chân request đang ghi.
  bool _isStale(_Upload u) =>
      !u.verified && !u.busy && _now().difference(u.lastActivity) > sessionTtl;

  Future<void> _expireStale() async {
    for (final u in _uploads.values.where(_isStale).toList()) {
      await _expire(u);
    }
  }

  Future<void> _expire(_Upload u) async {
    _uploads.remove(u.id);
    _byKey.remove(_keyOf(u.owner, u.incidentId, u.sha256));
    final part = _part(u);
    if (await part.exists()) await part.delete();
  }

  /// Xoá `.part` không thuộc phiên nào. Gọi lúc khởi động: phiên nằm trong RAM
  /// nên mọi `.part` còn lại từ lần chạy trước đều mồ côi. Trả số file đã xoá.
  Future<int> removeOrphanParts() async {
    final dir = Directory('${storage.path}/uploads');
    if (!await dir.exists()) return 0;
    final live = {for (final u in _uploads.values) _part(u).path};
    var removed = 0;
    await for (final entity in dir.list()) {
      if (entity is File &&
          entity.path.endsWith('.part') &&
          !live.contains(entity.path)) {
        await entity.delete();
        removed++;
      }
    }
    return removed;
  }

  /// Byte đã dành cho mọi phiên còn sống (cả đã xác minh). Phiên hết hạn đã
  /// bị xoá khỏi map nên tự nhả chỗ.
  int get _reservedBytes => _uploads.values.fold(0, (sum, u) => sum + u.size);

  static String _keyOf(String owner, String incidentId, String hash) =>
      '$owner|$incidentId|$hash';

  File _part(_Upload u) => File('${storage.path}/uploads/${u.id}.part');

  File _evidenceFile(_Upload u) {
    final dot = u.fileName.lastIndexOf('.');
    final ext = dot < 0 ? '' : u.fileName.substring(dot);
    return File(
      '${storage.path}/evidence/${u.incidentId}/'
      '${u.sha256}${_safeExt.hasMatch(ext) ? ext : ''}',
    );
  }

  static Map<String, String> _offsetHeaders(_Upload u) => {
    'upload-offset': '${u.offset}',
    'upload-length': '${u.size}',
    // Proxy / cache không được trả offset cũ.
    'cache-control': 'no-store',
  };

  static final _random = Random.secure();

  static String _newId() => [
    for (var i = 0; i < 16; i++)
      _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();

  static Future<Map<String, Object?>> _json(Request request) async {
    try {
      final decoded = jsonDecode(await request.readAsString());
      return decoded is Map<String, Object?> ? decoded : const {};
    } on FormatException {
      return const {};
    }
  }

  static Response _ok(Map<String, Object?> body) => Response.ok(
    jsonEncode(body),
    headers: {'content-type': 'application/json'},
  );

  static Response _error(int status, String code) => Response(
    status,
    body: jsonEncode({'error': code}),
    headers: {'content-type': 'application/json'},
  );
}

class _Upload {
  _Upload({
    required this.id,
    required this.owner,
    required this.incidentId,
    required this.fileName,
    required this.size,
    required this.sha256,
    required this.mime,
    required this.lastActivity,
  });

  final String id;
  final String owner;
  final String incidentId;
  final String fileName;
  final int size;
  final String sha256;
  final String mime;
  int offset = 0;

  /// Đang có PATCH ghi dở.
  bool busy = false;
  bool verified = false;

  /// Lần cuối có request hợp lệ tới phiên – để tính hết hạn.
  DateTime lastActivity;

  Map<String, Object?> toJson(int chunkSize) => {
    'uploadId': id,
    'incidentId': incidentId,
    'fileName': fileName,
    'mime': mime,
    'size': size,
    'sha256': sha256,
    'offset': offset,
    'chunkSize': chunkSize,
    'state': verified ? 'verified' : 'uploading',
  };
}
