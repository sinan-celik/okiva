# Roadmap checkpoint v0.41.5+48

**Date:** 24 December 2026  
**Type:** Documentation/planning only; no app binary release.

## Recorded priorities

1. **RevenueCat setup is the first integration task.** Create/configure the
   RevenueCat Android app, connect Google Play, create the existing helper-card
   products (`okiva_hint_5`, `okiva_eraser_5`, `okiva_path_clearer_5`), and
   provide the public Android SDK key through ignored local configuration.
   Keep purchases disabled until matching products are returned and Test Store
   plus Play closed-track cases pass. Never use a RevenueCat secret key in the
   client.
2. **Play Games follows:** configure the real Console project, OAuth/SHA-1,
   achievement IDs and test accounts, then verify sign-in and achievement sync
   on-device. Local progress remains available offline.
3. **Firebase Messaging/notifications follow:** FCM is not currently installed.
   Decide notification purpose, user permission/opt-in, localized content,
   foreground/background behavior, token lifecycle, deep links and privacy
   disclosures before implementing it.
4. **Store and publication preparation comes after integration QA:** signing
   and AAB, internal/closed testing, store assets and localization, privacy and
   Data safety disclosures, consent, Crashlytics symbols, and end-to-end
   device verification.

## Product and telemetry notes

- Difficulty tuning is a possible content task, not a commitment: ease/harden
  selected existing levels and consider chain/ice/stone combinations. Keep
  level IDs and saved progress stable; validate any shipped change with solver,
  replay, difficulty and gameplay tests. Do not increase the level count on
  this basis.
- Analytics and Crashlytics remain default-off, revocable and controlled by a
  shared Settings consent. Always-on collection would increase coverage but
  collect usage and Firebase diagnostic/device metadata from users who did not
  opt in; it needs an explicit product decision, privacy/legal review and
  matching Play disclosures. No change to collection behavior was made.
- `OKIVA_ADMIN` is a separate internal QA switch, guarded by `kDebugMode`; it
  unlocks levels for testing and must never be enabled in release. It is not a
  player feature. Firebase's build-time enable flag and DebugView are separate
  from this admin mode.
- A release build is not required for every edit. Use focused tests/analyzer
  for code, corpus/solver validation for level data, and debug/device builds
  for native integration. Reserve release APK/AAB builds for release
  candidates and release-specific packaging/signing checks.

## Validation and status

- Updated the versioned project ledger and roadmap; no Dart, level asset,
  runtime configuration or dependency changed.
- `git diff --check` and `python tool/static_quality.py` passed.
- No Flutter build or test suite was run because runtime behavior did not
  change.
