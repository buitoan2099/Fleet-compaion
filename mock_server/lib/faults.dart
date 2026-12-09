import 'dart:convert';
import 'dart:math';

import 'package:shelf/shelf.dart';

/// Gây lỗi có chủ đích để thử đồng bộ offline. Chỉ áp cho đường dẫn bắt đầu
/// bằng một trong [paths] (không làm hỏng đăng nhập).
///
/// - [failRate]: tỉ lệ trả 500 **trước** khi xử lý (server chưa ghi gì).
/// - [ackLossRate]: tỉ lệ xử lý xong rồi mới trả 502 – giả lập mất phản hồi:
///   server đã ghi nhưng client tưởng lỗi và gửi lại → phải không trùng.
/// - [latency]: trễ thêm cho mỗi request.
Middleware faults({
  double failRate = 0,
  double ackLossRate = 0,
  Duration latency = Duration.zero,
  List<String> paths = const ['trips'],
  Random? random,
}) {
  final rnd = random ?? Random();
  bool hit(double rate) => rate > 0 && rnd.nextDouble() < rate;

  return (inner) => (request) async {
    if (!paths.any(request.url.path.startsWith)) return inner(request);
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    if (hit(failRate)) return _error(500, 'injected_failure');
    final response = await inner(request);
    if (response.statusCode < 300 && hit(ackLossRate)) {
      await response.read().drain<void>();
      return _error(502, 'injected_ack_loss');
    }
    return response;
  };
}

Response _error(int status, String code) => Response(
  status,
  body: jsonEncode({'error': code}),
  headers: {'content-type': 'application/json'},
);
