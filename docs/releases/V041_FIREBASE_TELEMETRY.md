# OKIVA v0.41.0 — Firebase telemetry preparation

- Bumped the package to `0.41.0+43`.
- Added Firebase Core, Analytics and Crashlytics with collection disabled by
  default and explicit, revocable Settings consent.
- Added app/game/level start, post-grant RevenueCat purchase, rewarded-ad
  impression/reward events, and `app_language` / system-locale `country`
  properties. No Firebase user ID, GPS, receipt or transaction ID is sent by
  the app.
- Added Flutter/platform fatal error reporting only while the user has opted
  in. Revocation disables collection and deletes unsent Crashlytics reports.
- Added two consent strings across 30 locales (84 ARB keys), and local Firebase
  config examples/ignore rules.
- `flutter analyze`, all **72 Flutter tests**, the 102-file Dart format check,
  localization/static Python checks, 12 Python unit tests, full 1,500-level
  solver validation, and `flutter build apk --debug` passed. The build emits a
  future-compatibility warning because `games_services` applies Kotlin Gradle
  Plugin.
- No Firebase project options were supplied; live events, Crashlytics native
  symbol upload, store/privacy review and telemetry device verification remain
  pending.

See [Firebase setup and event contract](../development/FIREBASE_ANALYTICS_V041.md)
and [current status](../development/CURRENT_STATUS.md).
