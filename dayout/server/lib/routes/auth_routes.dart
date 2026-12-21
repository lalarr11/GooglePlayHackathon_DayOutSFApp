// lib/routes/auth_routes.dart
import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../../../auth/auth_service.dart';

const _jsonHeaders = {'content-type': 'application/json'};

/// Builds the /login and /register routes. Both expect a JSON body of
/// the form {"username": "...", "password": "..."} and respond with
/// {"success": bool, "error": string|null} — this shape is what
/// db_service.dart on the Flutter side should expect back.
Router authRouter() {
  final router = Router();
  final authService = AuthService();

  router.post('/login', (Request request) async {
    final Map<String, dynamic> body;
    try {
      body = jsonDecode(await request.readAsString()) as Map<String, dynamic>;
    } catch (_) {
      return _badRequest('Request body must be valid JSON.');
    }

    final username = (body['username'] as String?)?.trim() ?? '';
    final password = body['password'] as String? ?? '';
    if (username.isEmpty || password.isEmpty) {
      return _badRequest('Username and password are required.');
    }

    final result = await authService.login(username, password);
    return Response.ok(
      jsonEncode({'success': result.success, 'error': result.error}),
      headers: _jsonHeaders,
    );
  });

  router.post('/register', (Request request) async {
    final Map<String, dynamic> body;
    try {
      body = jsonDecode(await request.readAsString()) as Map<String, dynamic>;
    } catch (_) {
      return _badRequest('Request body must be valid JSON.');
    }

    final username = (body['username'] as String?)?.trim() ?? '';
    final password = body['password'] as String? ?? '';
    if (username.isEmpty || password.isEmpty) {
      return _badRequest('Username and password are required.');
    }

    final result = await authService.register(username, password);
    return Response.ok(
      jsonEncode({'success': result.success, 'error': result.error}),
      headers: _jsonHeaders,
    );
  });

  return router;
}

Response _badRequest(String message) {
  return Response(
    400,
    body: jsonEncode({'success': false, 'error': message}),
    headers: _jsonHeaders,
  );
}
