# OKIVA: authoritative current project status

**Source version:** `0.41.4+47` (24 December 2026). The package version is
defined in `pubspec.yaml`. Historical release notes describe their own versions;
this file is the current status authority.

## Verified in this workspace

- Flutter **3.47.0**, Dart **3.13.0**.
- Migrated app/test Material imports to standalone `material_ui` and runtime
  localization delegates to its `GlobalMaterialLocalizations.delegates`.
  Minimum Dart SDK is now 3.13. `l10n.yaml` adds a generated-file-only
  deprecation suppression because the upstream `gen-l10n` template still emits
  the legacy delegates.
- `flutter gen-l10n`, `flutter analyze` (no issues), all **72 Flutter tests**,
  and `flutter build apk --debug` succeeded. The supplied Flutter 3.50 analyzer
  environment is not installed here; verification used Flutter 3.47.0 / Dart
  3.13.0. The build warns that `games_services` uses the Kotlin Gradle Plugin,
  which Flutter plans to stop supporting in a future release.
- For v0.41.3+46, `flutter analyze`, all 72 Flutter tests,
  `python tool/static_quality.py`, and
  `flutter build apk --release --dart-define-from-file=config/ads.prod.json`
  passed. The generated release APK builds with the production rewarded-unit
  configuration; this does not replace physical-device ad verification.
- For v0.41.4+47, `flutter analyze`, all **75 Flutter tests**,
  `python tool/static_quality.py`, and the release APK build with local
  rewarded/interstitial configuration passed. Physical-device ad
  display/reward behavior is still pending.
- `dart format lib test integration_test` formatted 55 files. The required
  read-only check then passed: **103 files, 0 changes**.
- A physical device integration smoke test passed on a Samsung SM A546E
  (Android 16 / API 36), including both tap targets in the level 1001
  synchronized pair. This is a focused gameplay test, not broad device QA.
- The Dart game rules and `PuzzleSolver` replayed every shipped chain-enabled
  level: **334 levels / 361 synchronized groups**. Painter pixel checks cover
  blue/amber connectors; hit testing covers taps on either member. The
  on-device test confirms either member tap removes both arrows together.
- Python gates passed: 30 locale files / 84 matching keys, translation checker
  for its 25 non-beta locale set, static source/Markdown checks, 12 discovered
  Python unit tests, 500 new-level replay validation, and 11 chain-solver tests.
- The full 1,500-level solver check passed again for v0.41; the deterministic
  `validation_report.json` was refreshed without changing level assets.
- Independent Python solver: all **1,500/1,500** level assets solved across 15
  packs (24,034 explored states). The deterministic summary is
  `assets/levels/validation_report.json`; 1001-1500 replay proofs are in
  `assets/levels/validation_1001_1500.json`.
- Android manifest uses the registered OKIVA AdMob app ID
  `ca-app-pub-9577898832448553~3100157549`. Ignored `config/ads.prod.json`
  contains rewarded and interstitial production units. Debug builds still use
  Google's test units. Interstitials start after 100 unique level completions,
  then occur no more than every five unique completions and five minutes after
  any full-screen ad impression; they only appear between successful levels.
  No ad-free entitlement is configured, so helper-card purchases do not
  exempt users. Physical-device ad lifecycle/reward verification remains
  pending. iOS scaffold is absent.

## Current product and integration scope

- 1,500 levels; 30 selectable locales and 84 ARB keys; 20 local achievement
  reward milestones.
- Home routes to separate Levels and Achievements pages; both use the shared
  progress repository and reward logic.
- Help-card Market reward is callback-gated. Consumable purchases use the
  RevenueCat Flutter SDK and stay disabled until a public Android SDK key and
  matching non-subscription products are returned. Grants are deduplicated by
  RevenueCat transaction ID in the local EconomyStore.
- No RevenueCat project key or Play products are configured. The local
  SharedPreferences transaction ledger does not provide cross-device
  reconciliation, reinstall recovery, or refund reversal. No RevenueCat
  webhook backend or AdMob server-side reward verification is configured.
- Firebase Analytics/Crashlytics packages and event hooks are installed for the
  `okiva-game` project. The Android app `com.fizosoft.okiva`, generated
  `firebase_options.dart`, `google-services.json`, and Gradle plugins are
  configured. `OKIVA_FIREBASE_ENABLED` defaults to false and must be enabled by
  the Firebase debug build configuration. Settings consent is explicit, local,
  revocable and defaults off.
  `app_language` uses the selected app language; `country` is only the device
  system-locale region code (not GPS). Firebase SDK identifiers/device
  metadata may be collected after opt-in and must be covered by the privacy
  notice.
- Firebase debug configuration exists in the ignored
  `config/firebase.local.json`; generated Firebase options and
  `android/app/google-services.json` are present. No Android `key.properties`
  or keystore files were found. The production AdMob file
  `config/ads.prod.json` is also ignored. Ignore rules protect these paths and
  extensions. Git metadata and the `origin` remote are configured.
- Progress and economy are local SharedPreferences records, not a secure
  multi-device entitlement ledger. No timed card refill is implemented.
- Google Play Games identifiers and production account setup are external and
  remain unverified.

## Open work, in priority order

1. **Before GitHub publication:** review staged files and ignore rules.
   `.gitignore` excludes build output, `.dart_tool`, production/local billing
   configuration and signing files. The `origin` remote is configured.
2. **Before purchase testing:** configure the RevenueCat Android app/public SDK
   key and matching Google Play consumable products; verify RevenueCat Test
   Store and Play closed-track success/cancel/failure flows. Keep purchases
   disabled without those products. Add authenticated RevenueCat webhook
   processing and a durable ledger before offering cross-device recovery,
   refunds or server-secure balances.
3. **Before Firebase release:** verify live Analytics DebugView events and
   Crashlytics reports on a physical Android device, configure Crashlytics
   native symbol upload, and update the privacy notice. Verify that consent-off
   sends no events and consent revocation disables collection.
4. **Toolchain follow-up:** rerun `flutter analyze` with Flutter 3.50 or later
   and remove the generated-code deprecation suppression when upstream
   `gen-l10n` emits the standalone Material delegates.
5. **Device/store QA:** extend beyond the verified level 1001 chain smoke test:
   test production rewarded/interstitial lifecycle, reward callbacks and
   frequency, consent,
   purchase test-track cases, progress/economy
   migration, other level families, RTL/small screens, accessibility and
   low-end performance on physical Android devices.
6. **Localization:** native-speaker review of all 30 locales, including RTL,
   pluralization, CJK rendering and narrow-screen overflow. Key parity is not
   linguistic validation.
7. **Solver confidence:** the Dart solver/game rules now replay all
   chain-enabled levels, but do not yet have a full 1,500-level parity run.
8. **Difficulty/content:** difficulty remains provisional and has no human
   completion-rate calibration. Do not add levels until a content/test plan
   establishes quality.
9. **Toolchain maintenance:** verify Kotlin Gradle Plugin compatibility for
   remaining Android plugins on the next Flutter toolchain update.

## Commands

From the project root:

```powershell
flutter pub get
flutter gen-l10n
dart format lib test integration_test
flutter analyze
flutter test
flutter test integration_test\chain_level_smoke_test.dart -d <device-id>
python tool/check_locales.py
python tool/check_translation_quality.py
python tool/verify_500.py
python tool/verify_all_levels.py
python -m unittest discover -s tool -p "test_*.py"
python tool/static_quality.py
flutter build apk --debug
```

RevenueCat local setup: copy
`config/revenuecat.local.example.json` to the ignored
`config/revenuecat.local.json`, add the RevenueCat **public Android SDK key**,
then run `flutter run --debug --dart-define-from-file=config/revenuecat.local.json`.
Never add a RevenueCat secret (`sk_...`) to a client build.

Firebase local setup: copy
`config/firebase.local.example.json` to the ignored
`config/firebase.local.json`, set `OKIVA_FIREBASE_ENABLED` to `"true"`, and choose the Firebase debug launch
configuration. Collection still requires opt-in in Settings.
See [FIREBASE_ANALYTICS_V041.md](FIREBASE_ANALYTICS_V041.md).

Do not report real-device, production billing, native translation review,
Firebase project/live event or native Crashlytics upload, Play Games, or
performance verification as complete until those checks have actually been
run. The level 1001 synchronized-chain tap smoke test is verified on one
Android device; it does not complete the broader device QA gate.
