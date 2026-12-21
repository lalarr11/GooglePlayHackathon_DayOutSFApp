// bin/server.dart
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';
import 'package:dayout_server/routes/auth_routes.dart';

const _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type',
};

/// Lets the Flutter web build (running on its own origin) call this
/// API from the browser. Mobile/desktop builds don't need this, but it
/// doesn't hurt them either.
///
/// Importantly, this also catches exceptions from the inner handler.
/// If a route throws (e.g. the database is unreachable) and that error
/// response never passes through here, it comes back with no CORS
/// headers — the browser then blocks it and reports a generic
/// "Failed to fetch", hiding the real error. Catching here means the
/// error still gets CORS headers and a real body instead of vanishing.
Middleware _cors() {
  return (Handler innerHandler) {
    return (Request request) async {
      if (request.method == 'OPTIONS') {
        return Response.ok('', headers: _corsHeaders);
      }

      try {
        final response = await innerHandler(request);
        return response.change(
          headers: {...response.headers, ..._corsHeaders},
        );
      } catch (e, stackTrace) {
        // ignore: avoid_print
        print('Unhandled error while processing ${request.method} '
            '${request.url}: $e');
        // ignore: avoid_print
        print(stackTrace);
        return Response.internalServerError(
          body: '{"success": false, "error": "Server error. Try again."}',
          headers: {'content-type': 'application/json', ..._corsHeaders},
        );
      }
    };
  };
}

void main(List<String> args) async {
  final router = Router()..mount('/', authRouter());

  final handler = Pipeline()
      .addMiddleware(logRequests())
      .addMiddleware(_cors())
      .addHandler(router);

  final port = int.tryParse(Platform.environment['PORT'] ?? '') ?? 8081;

  try {
    final server = await shelf_io.serve(handler, InternetAddress.anyIPv4, port);
    // ignore: avoid_print
    print('Server listening on http://${server.address.host}:${server.port}');
  } on SocketException catch (e) {
    // ignore: avoid_print
    print(
      'Could not start the server on port $port: ${e.osError?.message ?? e.message}\n'
      'Something else is already listening on this port — either stop '
      'that process, or run with a different port, e.g.:\n'
      '  PORT=8081 dart run bin/server.dart',
    );
    exit(1);
  }
}