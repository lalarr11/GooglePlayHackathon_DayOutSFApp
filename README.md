# Day Out: SF

**A trip planner for Bay Area interns.** Pick a pre-built, peer-made route on a map and go, with no research.

Built for a **Google Play Hackathon, August 2026**. The app placed in the **Top 5 out of 100+ participants**.

## The challenge

We were tasked with identifying a local issue in Oakland and the San Francisco Bay Area.

- **Problem:** Thousands of summer interns are in the Bay Area for only 10 to 12 weeks, and planning a hangout is a chore. They revisit the same spots or skip weekends.
- **Solution:** Day Out: SF gives interns peer-made, pre-set routes on a map, matched to their preferences, so they skip the research.

In 6 hours, we built and deployed an end-to-end MVP using Flutter, FlutterFlow, and Dart.

## Features

- Login and registration with a Dart backend (bcrypt-hashed passwords)
- A 4-step preferences questionnaire for new users
- Google Map with route stops pinned from Google Maps links
- Route filters by transit type, hangout type, time, budget, and group size
- Expandable route cards with favorites
- "Add Route" form

Hackathon scope: route data is sample data, and filters, ratings and reviews, and saving new routes are not wired up yet.

## Tech

- **App:** Flutter, `google_maps_flutter`
- **Backend:** Dart (`shelf`), MySQL, `bcrypt`
- **Prototype:** FlutterFlow, Firebase (in `route_scout/`)

## Run it locally

You need [Flutter](https://docs.flutter.dev/get-started/install), [Dart](https://dart.dev/get-dart), and MySQL. The app lives in [`dayout/`](https://github.com/lalarr11/GooglePlayHackathon_DayOutSFApp/tree/main/dayout).

```bash
# Terminal 1: backend (needs a MySQL database with a `user` table: id, username, password_hash)
cd dayout/server
dart pub get
DB_HOST=127.0.0.1 DB_USER=root DB_PASSWORD=<password> DB_NAME=<db> dart run bin/server.dart

# Terminal 2: app (add your Google Maps API key in dayout/web/index.html)
cd dayout
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8081
```

## Creators

- Lalar Rajpurohit
- Alexander Melgar
- Alvin Tulud
- Saul Lopez Bueno

**Mentor:** Alex Berry
