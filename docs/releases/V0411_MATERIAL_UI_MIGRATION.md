# OKIVA v0.41.1 — standalone Material UI migration

- Bumped package version to `0.41.1+44`.
- Migrated all app, test, and integration-test Material imports to
  `package:material_ui/material_ui.dart` and added `material_ui: ^1.14.0`.
- Runtime localization delegates now use `GlobalMaterialLocalizations.delegates`
  from `material_ui`, including its matching Cupertino and Widgets delegates.
- The Flutter `gen-l10n` template still emits the legacy Material delegate
  property. `l10n.yaml` adds a narrowly scoped deprecation ignore to generated
  code; runtime code does not use that legacy list. Remove the suppression when
  the upstream generator migrates.
- Raised the minimum Dart SDK to 3.13, required by `material_ui` 1.14.0.
- On the available Flutter 3.47.0 / Dart 3.13.0 toolchain, `flutter analyze`
  reported no issues, all **72 Flutter tests** passed, and
  `flutter build apk --debug` succeeded. The Flutter 3.50 SDK that produced the
  original deprecation diagnostics was not available for a direct rerun.
- The build still reports the existing `games_services` Kotlin Gradle Plugin
  future-compatibility warning.
- The workspace formatter was applied to migrated files. A read-only check
  with the local Dart 3.13 CLI reports style differences in 55 workspace files
  (16 migrated files); no broad reformat was applied. Recheck with the same
  formatter version used by the Flutter 3.50 environment.

Migration reference:
[Flutter's official standalone Material/Cupertino migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
