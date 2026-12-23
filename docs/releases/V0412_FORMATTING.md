# OKIVA v0.41.2 — Dart formatting alignment

- Bumped package version to `0.41.2+45`.
- Applied the project Dart formatter to `lib`, `test`, and
  `integration_test` (55 files reformatted).
- Verified the non-writing gate:
  `dart format --output=none --set-exit-if-changed lib test integration_test`
  reports **103 files, 0 changes**.
- `flutter analyze` reported no issues and all **72 Flutter tests** passed
  after formatting; `flutter build apk --debug` succeeded.
- No gameplay behavior, localization keys, persisted data, or level assets
  changed.
