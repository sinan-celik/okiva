# OKIVA: authoritative current project status

**Source version:** `0.41.9+52` (25 December 2026). The package version is
defined in `pubspec.yaml`. Historical release notes describe their own versions;
this file is the current status authority.

## Verified in this workspace

- Flutter **3.47.0**, Dart **3.13.0**.
- v0.41.9+52 converted all 388 non-empty legacy `linkedArrows` levels to
  exclusive two-arrow groups. 304 levels retained their arrow positions;
  84 repositioned only chain arrows. The exact level IDs and group membership
  are in [chain_conversion_report.json](../../assets/levels/chain_conversion_report.json).
- All 1,500 levels have no remaining legacy links, contain only valid
  two-distinct-arrow groups, and solve/replay in both engines. Python solver:
  1,500/1,500, 23,546 states. The corpus has 722 chain-enabled levels and 849
  groups; [validation_report.json](../../assets/levels/validation_report.json)
  was refreshed.
- Eraser and Path Clearer now animate and remove an entire synchronized group,
  consume one card, and record progress for each removed arrow. Painter pixel
  tests verify both `⛓` markers and the connector remains intact.
- Final validation: `flutter analyze` passed; `flutter test` passed all 80
  tests; `python -m unittest discover -s tool -p "test_*.py"` passed all 13
  tests; `python tool/static_quality.py` and `git diff --check` passed;
  `dart format --output=none --set-exit-if-changed lib test integration_test`
  reported 104 files and 0 changes. The full solver command
  `python tool/verify_all_levels.py --write-report` passed.
- Baseline comparison against `HEAD` confirmed only the 388 intended levels
  changed semantically; all other level records, piece counts/IDs/shapes, and
  all non-chain mechanics were preserved. Difficulty metrics were refreshed
  with `python tool/analyze_difficulty.py`. No device settings were changed.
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
- v0.41.5+48 is documentation/planning only. `git diff --check` and
  `python tool/static_quality.py` passed; no application build or tests were
  run because runtime behavior did not change.
- v0.41.6+49 records a telemetry policy decision only. Documentation checks
  passed; no Flutter build/tests were run and collection behavior is unchanged.
  See [V0416_TELEMETRY_POLICY.md](../releases/V0416_TELEMETRY_POLICY.md).
- v0.41.7+50 adds an unpublished policy draft. `git diff --check` and
  `python tool/static_quality.py` passed; no Flutter build/tests were run and
  collection behavior is unchanged. Required identity/contact and policy
  details remain placeholders.
- v0.41.8+51 fixes a release-only startup crash: WorkManager's Room database
  is created reflectively, so `android/app/proguard-rules.pro` now preserves
  Room database constructors through R8. The unminified debug APK launched on
  the same phone before the fix; after the fix the production-config release
  APK launched on Samsung SM A546E (Android 16 / API 36), logged successful
  Firebase initialization and WorkManager initialization, and kept
  `MainActivity` resumed. App data was not cleared.
- The first release build attempt failed because the Gradle daemon's 8 GB heap
  could not allocate native memory on this 7 GB host. `android/gradle.properties`
  now caps heap/metaspace at 4 GB/2 GB. The retry passed with the temporarily
  selected JDK 17; Flutter's previous global JDK setting was restored. The
  generated APK is debug-signed, not production-signable.
- `git diff --check` and `python tool/static_quality.py` passed. Dart analyzer
  and tests were not run because this change does not modify Dart behavior.
- `dart format lib test integration_test` previously formatted 55 files. The
  current read-only check passes: **104 files, 0 changes**.
- A physical device integration smoke test passed on a Samsung SM A546E
  (Android 16 / API 36), including both tap targets in the level 1001
  synchronized pair. This is a focused gameplay test, not broad device QA.
- Before v0.41.9, the Dart game rules and `PuzzleSolver` replayed 334
  chain-enabled levels / 361 groups; the v0.41.9 full-corpus regression now
  covers all 1,500 levels. Existing device smoke coverage remains limited to
  level 1001; newly repositioned layouts still need device readability and
  gameplay QA.
- Python gates passed: 30 locale files / 84 matching keys, translation checker
  for its 25 non-beta locale set, static source/Markdown checks, 13 discovered
  Python unit tests (including the all-pack chain-data test), 500 new-level
  replay validation, and 11 chain-solver tests.
- After the v0.41.9 migration, the independent Python solver solved all
  **1,500/1,500** level assets across 15 packs (23,546 explored states). The
  deterministic summary is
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
  RevenueCat transaction ID in the local EconomyStore. The SDK is configured
  without a custom App User ID, so it uses its anonymous customer ID; no OKIVA
  membership is required.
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
- The user selected a target of default-on Analytics/Crashlytics after
  disclosures are ready. An unpublished draft exists at
  `docs/privacy/PRIVACY_POLICY_DRAFT.md`; the public URL, publisher legal name,
  privacy contact, retention settings and SDK details remain unconfirmed.
  Collection remains default-off until these and applicable Türkiye + EU/EEA
  requirements are verified. Any opt-out must remain easy to access.
- New installs receive three of each helper card as a universal starter
  balance. This gift is independent of analytics/crash-reporting choices.
- Firebase Cloud Messaging is not installed or implemented. Push notification
  purpose, permission/opt-in UX, localized content, foreground/background
  behavior, token lifecycle and privacy handling need design and device QA.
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

1. **Highest integration priority — RevenueCat:** configure its Android app,
   connect Google Play, set up `okiva_hint_5`, `okiva_eraser_5`, and
   `okiva_path_clearer_5`, and provide only the public Android SDK key through
   ignored local config. Verify Test Store and Play closed-track cases; keep
   purchases disabled until matching products are returned. Never add an
   `sk_...` secret to the app or Git. Add webhook-backed recovery/refund
   handling before promising cross-device entitlements.
2. **Google Play Games:** configure the Console project, OAuth/SHA-1 for the
   intended signing certificate, real achievement IDs and tester accounts;
   verify sign-in/sync on-device. Local achievements remain usable offline.
3. **Firebase Messaging notifications:** FCM is not installed or implemented.
   Decide notification purpose, permission/opt-in, token lifecycle, localized
   content, foreground/background/deep-link behavior and privacy disclosures
   before implementation.
4. **Publishing preparation, after integration QA:** signing and AAB, internal/
   closed Play testing, store listing/assets/localization, privacy policy and
   Data safety disclosures, consent, Crashlytics symbols, and final device QA.
   The v0.41.8 APK is debug-signed; production signing is still required.
   Review staged files and ignored local configuration before GitHub/Play
   publication. This is a future gate, not a claim that OKIVA is release-ready.
5. **Optional difficulty/content exploration:** consider easing/hardening
   selected existing levels and combinations involving chains, ice or stones.
   Preserve level IDs and progress; validate shipped changes with solver,
   replay, difficulty and gameplay checks. Do not increase level count based
   only on this proposal.
6. **Firebase privacy/telemetry:** the selected target is default-on after
   disclosures, but current behavior remains default-off. Complete the
   unpublished draft with publisher/contact, retention and SDK details; publish
   it, accurately complete Play Data safety disclosures, and verify applicable
   requirements for Türkiye and EU/EEA before enabling.
   Keep a visible, easy-to-use opt-out; never gate or reward acceptance.
   `OKIVA_FIREBASE_ENABLED` and Android manifest defaults currently disable
   collection.
7. Verify Firebase DebugView, Crashlytics, consent-off and revocation on a
   physical device; complete Crashlytics symbol upload and privacy review.
8. Rerun `flutter analyze` on Flutter 3.50 or later; arrange native-speaker
   review for all 30 locales; establish full Dart/Python solver parity and
   physical-device gameplay/accessibility QA.
9. Track Flutter's Kotlin Gradle Plugin migration warning for `games_services`.

## Validation/build scope

- Do not build a release APK/AAB for every change. Use formatter/analyzer and
  focused tests for Dart changes, corpus/solver checks for level data, and a
  debug build/device test for native integration. Reserve release builds for
  release candidates or release-only packaging/signing/configuration checks.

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
