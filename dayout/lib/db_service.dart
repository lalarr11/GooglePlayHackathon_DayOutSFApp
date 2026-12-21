// db_service.dart
import 'dart:convert';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

/// Talks to the dayout_server backend (see server/) instead of MySQL
/// directly. This is what replaced the old mysql_client-based version:
/// that approach couldn't work on Flutter Web (browsers can't open raw
/// TCP sockets) and meant shipping the `root` DB password inside the
/// client. Now the client only ever sends a username/password over
/// HTTP to a server you control, and that server is the one holding
/// real credentials and talking to MySQL.
///
/// Same public API as before (`checkLogin`, `registerUser` returning
/// bool) — login_popup.dart doesn't need any changes.
class DbService {
  DbService._();
  static final DbService instance = DbService._();

  /// Where the backend is running. `10.0.2.2` is how the Android
  /// emulator reaches its host machine's `localhost` — this is the
  /// same gotcha that caused the original MySQL connection to hang,
  /// so it's handled here once rather than re-discovered later.
  /// Override with the --dart-define below for a real device or a
  /// deployed server.
  static String get _baseUrl {
    const override = String.fromEnvironment('API_BASE_URL');
    if (override.isNotEmpty) return override;

    if (kIsWeb) return 'http://localhost:8080';
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:8080';
    return 'http://localhost:8080'; // iOS simulator, desktop
  }

  /// Checks [username]/[password] against the backend.
  /// Returns true if the credentials are valid.
  Future<bool> checkLogin(String username, String password) async {
    final body = await _post('/login', username, password);
    return body['success'] == true;
  }

  /// Registers a new account. Returns true on success, false if it
  /// failed — most commonly because the username is already taken.
  Future<bool> registerUser(String username, String password) async {
    final body = await _post('/register', username, password);
    return body['success'] == true;
  }

  Future<Map<String, dynamic>> _post(
    String path,
    String username,
    String password,
  ) async {
    final uri = Uri.parse('$_baseUrl$path');
    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      final decoded = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode >= 400) {
        // ignore: avoid_print
        print(
          'Request to $path failed (${response.statusCode}): '
          '${decoded['error']}',
        );
      }

      return decoded;
    } catch (e, stackTrace) {
      // Most likely cause here: the server isn't running, or _baseUrl
      // doesn't point at it (wrong host for the platform you're on —
      // see the comment on _baseUrl above).
      // ignore: avoid_print
      print('Failed to reach the server at $uri: $e');
      // ignore: avoid_print
      print(stackTrace);
      rethrow;
    }
  }

  /// No-op now that there's no persistent connection to hold open —
  /// kept so callers (e.g. app shutdown hooks) don't need to change.
  Future<void> close() async {}
}