# DayOut SF

Plan a day out, mapped. DayOut lets you filter outing routes by how you travel, how long you have, your budget, and group size, then see a route's stops pinned on a map.

Built for a Google Play Hackathon, August 2026 (App Placed in the Top 5, out of 100+ participants)

## What's in this repo

| Folder | What it is |
|---|---|
| [`dayout/`](https://github.com/lalarr11/GooglePlayHackathon_DayOutSFApp/tree/main/dayout) | **The demo app.** A Flutter app (map + route filters + login) plus a small Dart backend in [`dayout/server/`](https://github.com/lalarr11/GooglePlayHackathon_DayOutSFApp/tree/main/dayout/server). |
| `route_scout/` | An earlier prototype of the route-discovery screen, exported from FlutterFlow and backed by Firebase. Not used by the demo. |
| `todo` | Quick run notes. |

## The demo app (`dayout/`)

**Working now**
- Google Map centered on Oakland, CA, with pins added from Google Maps links
- Filters: transit type (walking, transit, car), hangout type (casual, date), time (under 1 hr to 8+ hrs), budget ($0 to $100+ in $20 steps), group size (1 to 15)
- Scrollable route cards that expand, and can be favorited
- Tapping a route card drops pins on the map
- Login and register popup, backed by the server (passwords hashed with bcrypt)
- "Add Route" form, plus Profile and Settings pages

**Still placeholder** (hackathon scope)
- Route cards are sample data, and tapping one pins three fixed San Francisco locations
- "Apply Filters" collects the values but only prints them; it does not filter results yet
- "Add Route" does not save anywhere yet
- Profile and Settings are placeholder pages

## Run it locally

You need [Flutter](https://docs.flutter.dev/get-started/install), [Dart](https://dart.dev/get-dart), and a MySQL server.

```bash
git clone https://github.com/lalarr11/GooglePlayHackathon_DayOutSFApp.git
cd GooglePlayHackathon_DayOutSFApp
```

You need **2 terminals**.

**1. Database.** Create a database and this table:

```sql
CREATE TABLE IF NOT EXISTS user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL
);
```

**2. Backend (terminal 1)**

```bash
cd dayout/server
dart pub get
DB_HOST=127.0.0.1 DB_PORT=3306 DB_USER=root DB_PASSWORD=<your password> DB_NAME=<your db> dart run bin/server.dart
```

It prints `Server listening on http://0.0.0.0:8081`. Set `PORT=<number>` to change the port.

**3. App (terminal 2)**

```bash
cd dayout
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8081
```

**Google Maps key.** The map needs a Google Maps API key. Put yours in `dayout/web/index.html` for web, or in `dayout/android/app/src/main/AndroidManifest.xml` for Android (it currently says `YOUR_API_KEY_HERE`).

## Tech

- **App:** Flutter, `google_maps_flutter`, `google_fonts`, `http`
- **Backend:** Dart with `shelf` and `shelf_router`, `mysql_client`, `bcrypt`
- **Prototype (`route_scout/`):** FlutterFlow, Firebase / Firestore

## API

The server exposes two endpoints. Both take JSON `{"username": "...", "password": "..."}` and return `{"success": true|false, "error": "..." | null}`.

- `POST /register`
- `POST /login`

## Creators
Lalar Rajpurohit, Alexander Melgar, Alvin Tulud, Saul Lopez Bueno

**Mentor:** Alex Berry
