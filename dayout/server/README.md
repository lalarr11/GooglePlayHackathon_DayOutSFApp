# dayout_server

Backend API for the DayOut app. Holds the real MySQL credentials and
exposes `/login` and `/register` over HTTP, so the Flutter app never
opens a database connection itself — that's what fixed the Flutter Web
`Unsupported operation: Socket constructor` error, and it also means the
app no longer ships with your `root` password embedded in it.

## Setup

1. Install dependencies:
   ```
   dart pub get
   ```

2. This version hashes passwords with bcrypt instead of storing them as
   plaintext, so the `user` table needs a `password_hash` column
   instead of `password`:
   ```sql
   CREATE TABLE IF NOT EXISTS user (
     id INT AUTO_INCREMENT PRIMARY KEY,
     username VARCHAR(255) NOT NULL UNIQUE,
     password_hash VARCHAR(255) NOT NULL
   );
   ```
   If you already have a `user` table with a plaintext `password`
   column from testing, drop/recreate it (or rename the column and
   re-register your test accounts) — old plaintext values won't match
   `BCrypt.checkpw`.

3. By default the server connects to `127.0.0.1:3306` with user `root`
   and the same password/db name used during development. Override any
   of these with environment variables instead of editing the code:
   ```
   DB_HOST=127.0.0.1 DB_PORT=3306 DB_USER=root DB_PASSWORD=yourpassword DB_NAME=mydb dart run bin/server.dart
   ```

## Run it

```
dart run bin/server.dart
```

You should see:
```
Server listening on http://0.0.0.0:8080
```

## Test it

```
curl -X POST http://localhost:8080/register \
  -H "Content-Type: application/json" \
  -d '{"username": "testuser", "password": "testpass"}'

curl -X POST http://localhost:8080/login \
  -H "Content-Type: application/json" \
  -d '{"username": "testuser", "password": "testpass"}'
```

Both return `{"success": true/false, "error": "..." | null}`.

## Next step

`db_service.dart` on the Flutter side should be updated to call
`POST http://<this-server>/login` and `/register` with `package:http`
instead of talking to MySQL directly — same method signatures
(`checkLogin`, `registerUser`), so `login_popup.dart` won't need to
change at all. Happy to write that update when you're ready for it.
