import 'dart:io';

import 'package:mock_server/auth_api.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';

/// Chạy: `PORT=8081 dart run bin/server.dart`
/// `ACCESS_TTL_SEC=30` → access token hết hạn nhanh, để thử luồng refresh.
void main(List<String> args) async {
  final env = Platform.environment;
  final accessTtl = int.tryParse(env['ACCESS_TTL_SEC'] ?? '');
  final auth = AuthApi(
    accessTtl: accessTtl == null
        ? const Duration(minutes: 5)
        : Duration(seconds: accessTtl),
  );

  final router = Router()
    ..get('/health', (Request _) => Response.ok('ok\n'))
    ..mount('/', auth.router.call);

  final handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);

  final port = int.parse(env['PORT'] ?? '8081');
  final server = await serve(handler, InternetAddress.anyIPv4, port);
  print('Server listening on port ${server.port}');
}
