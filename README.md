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

The app is in `dayout/`. You need [Flutter](https://docs.flutter.dev/get-started/install), Chrome, and a [Google Maps API key](https://developers.google.com/maps/documentation/javascript/get-api-key).

**1. Clone the repo**
```bash
git clone https://github.com/lalarr11/GooglePlayHackathon_DayOutSFApp.git
cd GooglePlayHackathon_DayOutSFApp/dayout
```

**2. Add your Maps key.** In `web/index.html`, replace the key after `maps.googleapis.com/maps/api/js?key=`.

**3. Run the app**
```bash
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8081
```
Click **Skip for testing** on the login popup to explore the app without a backend.

**Optional: enable login and registration** (needs MySQL)

1. Create the database:
```sql
CREATE DATABASE dayout;
USE dayout;
CREATE TABLE user (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL
);
```
2. In a second terminal, start the backend:
```bash
cd GooglePlayHackathon_DayOutSFApp/dayout/server
dart pub get
DB_HOST=127.0.0.1 DB_PORT=3306 DB_USER=root DB_PASSWORD=<your password> DB_NAME=dayout dart run bin/server.dart
```
You should see `Server listening on http://0.0.0.0:8081`.

## Creators

Lalar Rajpurohit, Alexander Melgar, Alvin Tulud, Saul Lopez Bueno

**Mentor:** Alex Berry
