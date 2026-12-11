import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

/// Chuyến đi + điểm GPS trong bộ nhớ (mất khi tắt server).
///
/// Idempotent theo **khoá dữ liệu**, không cần lưu bảng Idempotency-Key:
/// - `PUT /trips/<id>`: id do client tạo, gửi lại = ghi đè cùng giá trị.
/// - `PUT /trips/<id>/points`: điểm lưu theo `(tripId, seq)`, trùng thì bỏ.
///   Trả `ackSeq` = seq lớn nhất **liền mạch từ 1** server đang có → client
///   biết chính xác gửi tiếp từ đâu, kể cả khi lô trước nhận thiếu.
class TripsApi {
  TripsApi({required this.ownerOf});

  /// Chủ của request (số điện thoại) hoặc `null` nếu chưa đăng nhập.
  final String? Function(Request request) ownerOf;

  final _trips = <String, _Trip>{};

  Router get router => Router()
    ..get('/trips', _list)
    ..put('/trips/<id>', _upsert)
    ..put('/trips/<id>/points', _putPoints)
    ..get('/trips/<id>/points', _getPoints);

  Response _list(Request request) {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final trips = _trips.values.where((t) => t.owner == owner);
    return _ok({
      'trips': [for (final t in trips) t.toJson()],
    });
  }

  Future<Response> _upsert(Request request, String id) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final body = await _json(request);
    final startedAt = DateTime.tryParse('${body['startedAt']}');
    final status = body['status'];
    if (startedAt == null || status is! String) {
      return _error(400, 'invalid_trip');
    }
    final existing = _trips[id];
    if (existing != null && existing.owner != owner) {
      return _error(403, 'forbidden');
    }
    final trip = (existing ?? _Trip(id, owner))
      ..startedAt = startedAt
      ..endedAt = DateTime.tryParse('${body['endedAt']}')
      ..status = status
      ..interruptReason = body['interruptReason'] as String?
      ..distanceM = (body['distanceM'] as num?)?.toDouble()
      ..pausedMs = (body['pausedMs'] as num?)?.toInt() ?? 0;
    _trips[id] = trip;
    return _ok(trip.toJson());
  }

  Future<Response> _putPoints(Request request, String id) async {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final trip = _trips[id];
    // Chưa có chuyến → client phải PUT /trips/<id> trước (thứ tự trong hàng đợi).
    if (trip == null) return _error(404, 'trip_not_found');
    if (trip.owner != owner) return _error(403, 'forbidden');
    final points = (await _json(request))['points'];
    if (points is! List) return _error(400, 'invalid_points');
    for (final p in points) {
      final seq = p is Map ? p['seq'] : null;
      if (seq is! int || seq < 1) return _error(400, 'invalid_points');
      trip.points.putIfAbsent(seq, () => Map<String, Object?>.from(p as Map));
    }
    return _ok({'ackSeq': trip.ackSeq});
  }

  Response _getPoints(Request request, String id) {
    final owner = ownerOf(request);
    if (owner == null) return _error(401, 'unauthorized');
    final trip = _trips[id];
    if (trip == null || trip.owner != owner) {
      return _error(404, 'trip_not_found');
    }
    final seqs = trip.points.keys.toList()..sort();
    return _ok({
      'ackSeq': trip.ackSeq,
      'count': seqs.length,
      'points': [for (final s in seqs) trip.points[s]],
    });
  }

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

class _Trip {
  _Trip(this.id, this.owner);

  final String id;
  final String owner;
  DateTime? startedAt;
  DateTime? endedAt;
  String status = 'recording';
  String? interruptReason;
  double? distanceM;

  /// Thời gian không ghi (app bị tắt rồi ghi tiếp) – client trừ khỏi thời lượng.
  int pausedMs = 0;

  /// seq → điểm (JSON client gửi). Map nên gửi lại không tạo trùng.
  final points = <int, Map<String, Object?>>{};

  int get ackSeq {
    var seq = 0;
    while (points.containsKey(seq + 1)) {
      seq++;
    }
    return seq;
  }

  Map<String, Object?> toJson() => {
    'id': id,
    'startedAt': startedAt?.toUtc().toIso8601String(),
    'endedAt': endedAt?.toUtc().toIso8601String(),
    'status': status,
    'interruptReason': interruptReason,
    'distanceM': distanceM,
    'pausedMs': pausedMs,
    'pointCount': points.length,
    'ackSeq': ackSeq,
  };
}
