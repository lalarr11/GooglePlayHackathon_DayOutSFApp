// lib/db.dart
import 'dart:io';
import 'package:mysql_client/mysql_client.dart';

/// Server-side MySQL connection manager.
///
/// This is the one place in the whole system that's allowed to hold
/// real database credentials — unlike the Flutter app, this runs on a
/// machine you control (your own server/container), not in a browser
/// tab or a device someone could decompile. This is exactly why the
/// client should be talking to this server over HTTP instead of
/// opening a MySQL socket itself.
class Db {
  Db._();
  static final Db instance = Db._();

  MySQLConnection? _connection;

  /// Reads connection settings from environment variables so real
  /// credentials never need to be committed to source control. Falls
  /// back to the same local defaults used during development.
  Future<MySQLConnection> connection() async {
    final existing = _connection;
    if (existing != null && existing.connected) {
      return existing;
    }

    final conn = await MySQLConnection.createConnection(
      host: Platform.environment['DB_HOST'] ?? '127.0.0.1',
      port: int.tryParse(Platform.environment['DB_PORT'] ?? '') ?? 3306,
      userName: Platform.environment['DB_USER'] ?? 'root',
      password: Platform.environment['DB_PASSWORD'] ?? 'pokemon',
      databaseName: Platform.environment['DB_NAME'] ?? 'mydb',
      secure: true, // Set true if your MySQL server requires SSL/TLS
    );

    await conn.connect();
    // ignore: avoid_print
    print('Connected to MySQL.');
    _connection = conn;
    return conn;
  }

  Future<void> close() async {
    await _connection?.close();
    _connection = null;
  }
}
