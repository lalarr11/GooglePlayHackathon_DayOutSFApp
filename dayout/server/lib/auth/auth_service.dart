// lib/auth/auth_service.dart
import 'package:bcrypt/bcrypt.dart';
import '../db.dart';

/// Outcome of a login or register attempt. Kept as a small value type
/// so the route handlers don't need to know anything about SQL or
/// bcrypt — they just read `.success` and `.error`.
class AuthResult {
  final bool success;
  final String? error;

  const AuthResult.success()
      : success = true,
        error = null;

  const AuthResult.failure(this.error) : success = false;
}

/// Handles credential checking and account creation against the
/// `user` table. This is where passwords actually get hashed —
/// nothing upstream of this (the route handler, the Flutter app)
/// ever sees or stores a raw password.
class AuthService {
  Future<AuthResult> login(String username, String password) async {
    final conn = await Db.instance.connection();

    final result = await conn.execute(
      'SELECT password FROM user WHERE username = :username LIMIT 1',
      {'username': username},
    );

    if (result.rows.isEmpty) {
      // Same message as a wrong password — don't reveal whether the
      // username exists.
      return const AuthResult.failure('Incorrect username or password.');
    }

    final storedHash = result.rows.first.colAt(0);
    if (storedHash == null || !_matchesHash(password, storedHash)) {
      return const AuthResult.failure('Incorrect username or password.');
    }

    return const AuthResult.success();
  }

  /// Wraps BCrypt.checkpw so a row that doesn't actually contain a
  /// valid bcrypt hash — e.g. leftover plaintext from before this
  /// table switched to hashed passwords — fails the login cleanly
  /// instead of throwing and taking down the whole request. If you
  /// hit this, it means the `user` table has stale test data; the fix
  /// is to clear it out and re-register through /register so every
  /// row gets a real hash (see server/README.md).
  bool _matchesHash(String password, String storedHash) {
    try {
      return BCrypt.checkpw(password, storedHash);
    } catch (e) {
      // ignore: avoid_print
      print(
        'Stored password is not a valid bcrypt hash — likely stale '
        'plaintext test data. Clear the `user` table and re-register. ($e)',
      );
      return false;
    }
  }

  Future<AuthResult> register(String username, String password) async {
    final conn = await Db.instance.connection();

    final existing = await conn.execute(
      'SELECT iduser FROM user WHERE username = :username LIMIT 1',
      {'username': username},
    );
    if (existing.rows.isNotEmpty) {
      return const AuthResult.failure('That username is already taken.');
    }

    final hash = BCrypt.hashpw(password, BCrypt.gensalt());
    await conn.execute(
      'INSERT INTO user (username, password) VALUES (:username, :hash)',
      {'username': username, 'hash': hash},
    );

    return const AuthResult.success();
  }
}