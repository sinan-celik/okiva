# OKIVA v0.41.3+46 — AdMob rewarded unit configuration

**Date:** 24 December 2026

## Changes

- Configured the Android AdMob application ID
  `ca-app-pub-9577898832448553~3100157549` in the Android manifest.
- Added the Android production rewarded-ad unit ID
  `ca-app-pub-9577898832448553/2638278065` to the ignored local
  `config/ads.prod.json`.
- Debug builds continue to use Google's official rewarded test unit. The
  production ID is only injected into a release build through the local
  `--dart-define-from-file` configuration.
- Bumped the Flutter package version from `0.41.2+45` to `0.41.3+46`.
- Established an append-only, versioned change-log rule for future agents in
  `AGENTS.md`. Earlier release entries remain preserved.

## Validation

- Android manifest AdMob app ID parsed and matched the configured ID.
- `flutter analyze`: passed.
- `flutter test`: all 72 tests passed.
- `flutter build apk --release --dart-define-from-file=config/ads.prod.json`:
  passed.

## Still pending

- Verify ad loading, impression, earned-reward callback and consent behavior on
  a physical Android device.
- The local production config is ignored by Git; provide the unit ID
  configuration separately for other clones/build environments.
