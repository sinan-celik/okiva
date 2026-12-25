> **Current status (v0.41.10+53, 25 December 2026):** 1,500 levels, 30 locales, 20 achievement reward milestones. All levels pass Python and Dart solving; synchronized chains always contain two distinct arrows, and both members render `⛓`. Level completion now has a saved-once celebration, temporary mistake-based stars and an explicit animated next-level transition. RevenueCat project/products are the first pending integration; Play Games Console setup and Firebase Messaging notifications follow. Analytics/Crashlytics remain disabled until the unpublished [privacy-policy draft](docs/privacy/PRIVACY_POLICY_DRAFT.md) is completed and Türkiye + EU/EEA requirements are verified.

# OKIVA v0.41.10 | Fizosoft

Fizosoft's Android-first Flutter arrow puzzle. Package: `okiva`; Android ID:
`com.fizosoft.okiva`. The current source version is `0.41.10+53`.

## Current project snapshot

- 1,500 levels in 15 asset packs, with 6x6 through 12x12 boards.
- Chain groups always contain two distinct arrows; both show `⛓` and leave
  together. No level retains a legacy `linkedArrows` prerequisite.
- 30 selectable locales and 89 ARB keys; native-speaker QA is still required.
- Material widgets use the standalone `material_ui` package; minimum Dart SDK
  is 3.13.
- 20 local achievement reward milestones and a callback-gated Market.
- Google Play consumable purchases use RevenueCat and remain disabled without a
  configured public SDK key and matching store products. The local transaction
  ledger is not cross-device or refund reconciliation. RevenueCat creates an
  anonymous App User ID; an OKIVA membership is not required.
- Android scaffold is present; the physical-device chain smoke test passed on
  one Samsung device. iOS is absent, and broad device QA remains pending.
- Fixed the release-only Android startup crash in v0.41.7 by retaining
  reflectively created Room database constructors for R8. Release v0.41.8+51
  launches on Samsung SM A546E (Android 16 / API 36); the APK is debug-signed
  and is not a Play-ready build.
- Android AdMob rewarded and interstitial IDs are configured. Interstitials
  are frequency-capped and appear only between levels after the first 100
  unique completions. Debug continues to use Google's official test units.
  Physical-device ad behavior still needs verification.
- Analytics and Crashlytics require a Firebase project and local configuration.
  Collection is off until the user opts in; country is only the device locale's
  region code, never GPS.
- The target is to enable Analytics/Crashlytics by default after privacy/Data
  safety disclosures and regional requirements are ready. An unpublished
  draft exists, but its publisher/contact and SDK details are incomplete; the
  public policy URL is not available, so collection remains default-off for
  now. Consent must remain easy to decline/disable; starter cards are not tied
  to consent.
- Firebase Cloud Messaging and notification delivery are not implemented yet.

## Verify locally

```powershell
flutter pub get
flutter gen-l10n
dart format lib test integration_test
flutter analyze
flutter test
# Optional: run the physical-device chain smoke test with a connected Android device.
flutter test integration_test\chain_level_smoke_test.dart -d <device-id>
python tool/check_locales.py
python tool/check_translation_quality.py
python tool/verify_500.py
python tool/verify_all_levels.py
python -m unittest discover -s tool -p "test_*.py"
python tool/static_quality.py
flutter build apk --debug
```

See [AGENTS.md](AGENTS.md) for handoff rules, [PROJECT_SPEC.md](docs/development/PROJECT_SPEC.md) for current product decisions, and [docs/INDEX.md](docs/INDEX.md) for all project documentation.

## v0.40.0

- RevenueCat `purchases_flutter` now owns the Android consumable purchase
  boundary; direct `in_app_purchase` and the custom Play-token URL were removed.
- Purchase success requires a matching transaction and a persisted,
  transaction-ID-deduplicated helper-card grant. Purchases remain disabled
  until the public Android SDK key and products are configured.
- Dart game rules replay all 334 chain-enabled shipped levels (361 groups);
  arrow hit selection and blue/amber connector rendering have regressions.
- `flutter analyze`, all 68 Flutter tests, the chain integration smoke test on
  both group members, and `flutter build apk --debug` passed. Live
  RevenueCat/Play billing and broader device QA remain pending. See
  [v0.40 billing setup](docs/development/MARKET_BILLING_V040.md).

## v0.41.0

- Added Firebase Analytics and Crashlytics behind a default-off, revocable
  opt-in in Settings; event hooks cover app/game/level starts, successful
  RevenueCat purchases, rewarded-ad impressions, and earned ad rewards.
- Added `app_language` and device-locale `country` properties. No name, email,
  GPS location, receipt, or transaction identifier is sent by the app.
- Added 2 localized consent strings across 30 locales (84 ARB keys total).
- Verified 72 Flutter tests, analyzer, the 102-file Dart format check, Python
  locale/static/1,500-level solver gates, and an Android debug APK build.
- Firebase project options, Android Crashlytics Gradle symbol upload, live
  event verification, and privacy-policy review remain pending. See
  [Firebase setup and event contract](docs/development/FIREBASE_ANALYTICS_V041.md).

## v0.41.1

- Migrated all app/test Material imports to the official standalone
  `material_ui` package to address Flutter 3.50 deprecations.
- Runtime localization delegates now come from `material_ui`; generated
  `gen-l10n` source retains a scoped deprecation ignore because Flutter's
  generator still emits its legacy delegate list.
- Minimum Dart SDK is now 3.13, matching the selected package version.
- All 72 Flutter tests, `flutter analyze`, and the Android debug build passed
  on the available Flutter 3.47.0 / Dart 3.13.0 toolchain. The exact Flutter
  3.50 SDK from the reported analyzer output was not available for a rerun.
  See [the migration note](docs/releases/V0411_MATERIAL_UI_MIGRATION.md).

## v0.41.2

- Formatted all 103 Dart files under `lib`, `test`, and `integration_test` with
  the project Flutter/Dart formatter.
- `dart format --output=none --set-exit-if-changed lib test integration_test`
  now passes with 0 changes; all 72 Flutter tests and `flutter analyze` pass,
  and the Android debug APK builds successfully.
- No gameplay, locale keys, saved data, or level assets changed.

## v0.41.3

- Configured the Android production rewarded-ad unit ID locally; debug builds
  continue to use Google's official test unit.
- Bumped package version to `0.41.3+46`.
- Added the append-only, versioned change-log policy to `AGENTS.md` and recorded
  this release in the project ledger and release notes.
- `flutter analyze`, all 72 Flutter tests, and a release APK build using the
  local production-ad configuration passed. Physical-device ad lifecycle and
  reward verification remain pending.
- Local production ad configuration is ignored by Git and must be supplied
  separately for another checkout.

## v0.41.4

- Configured the Android interstitial unit locally; interstitials begin after
  100 unique level completions, then run at most every 5 completions and at
  least 5 minutes after any full-screen ad impression.
- Interstitials appear only after a successful level completion and before the
  next level. Unavailable ads are skipped; debug builds use Google's test unit.
- Recorded interstitial impressions in consent-gated Firebase Analytics and
  persisted a shared rewarded/interstitial cooldown.
- Added focused frequency-policy tests and bumped the package to `0.41.4+47`.
- `flutter analyze`, all 75 Flutter tests, `python tool/static_quality.py`,
  and the production-config release build passed; physical-device ad testing
  remains outstanding. See [current status](docs/development/CURRENT_STATUS.md).
- There is no configured ad-free purchase entitlement yet; helper-card
  purchases do not currently exempt a device from interstitials.

## v0.41.5+48 (documentation-only roadmap checkpoint)

- Prioritized RevenueCat project/product setup, followed by Play Games and
  Firebase Messaging notifications; store/release preparation follows.
- Recorded optional level difficulty and chain/ice/stone tuning without
  changing level assets, IDs, or gameplay.
- Documented that release builds are for release candidates/native packaging
  checks, not every edit. No Flutter build or tests were run for this
  documentation-only update.

## v0.41.6+49 (telemetry policy decision)

- Recorded the user's preference for default-on Analytics/Crashlytics after
  disclosures, with current collection remaining off until the public policy
  URL and Türkiye + EU/EEA requirements are verified.
- Confirmed RevenueCat anonymous identity does not require an OKIVA account.
- Existing fresh-install starter balance is 3 of each helper card for everyone;
  no consent-linked reward or additional gift was added.
- `git diff --check` and `python tool/static_quality.py` passed. Documentation
  only; no Flutter build or tests were run.
- See [the full policy decision](docs/releases/V0416_TELEMETRY_POLICY.md).

## v0.41.7+50 (unpublished privacy-policy draft)

- Added an implementation-based policy draft with explicit placeholders;
  publisher identity, public contact, data retention, exact SDK disclosures and
  regional review remain outstanding.
- Collection behavior is unchanged and remains off by default. No consent
  prompt, collection default, app code or runtime behavior changed.
- `git diff --check` and `python tool/static_quality.py` passed. No Flutter
  build or tests were run; this is documentation-only.

## v0.41.8+51 (Android release startup fix)

- Fixed the release-only WorkManager startup crash with a Room constructor
  keep rule for R8; reduced Gradle memory limits to fit the available host.
- Diagnostic v0.41.7+50 `flutter build apk --debug` passed and launched on
  the same device with existing app data. The v0.41.8 production-config release
  build passed on JDK 17 after a native-memory failure with the 8 GB heap.
- Installed and launched release version 0.41.8+51 on Samsung SM A546E
  (Android 16 / API 36); WorkManager initialized and the main activity stayed
  active. App data was preserved.
- `git diff --check` and `python tool/static_quality.py` passed. No Dart
  analyzer/tests were run. The APK remains debug-signed; signing and broader
  release QA are still required.
- See [the release record](docs/releases/V0418_ANDROID_STARTUP_FIX.md).

## v0.41.9+52 (synchronized chain migration)

- Converted all 388 legacy-linked levels into exclusive two-arrow
  `chainGroups`; 304 kept their arrow layout and 84 had only chain-member
  positions adjusted. Exact IDs and groups are in
  [the conversion report](assets/levels/chain_conversion_report.json).
- Updated the painter to show `⛓` on both members while preserving the
  connector. Eraser and Path Clearer now animate/remove the full group, spend
  one card, and count each removed arrow in progress.
- All 1,500 levels solve in both Python and Dart; the refreshed Python
  validation report records 23,546 explored states. Full test results and
  remaining physical-device layout QA are in
  [the release record](docs/releases/V0419_SYNCHRONIZED_CHAINS.md).

## v0.41.10+53 (level completion flow)

- Replaced the win dialog with a roughly 700 ms celebration, a localized
  springing result panel, and temporary 3/2/1 stars for 0/1-2/3+ mistakes.
  Progress is saved once before the panel appears; stars are not persisted.
- The next button is double-tap guarded. The existing interstitial policy is
  called after the button press and before a 500 ms board transition with
  staggered arrow arrivals. Replay, main-menu, final-level and admin behavior
  are handled without auto-advancing.
- Reduced motion uses short fades without particles, bounce, slide or arrow
  drops. Five new completion strings are translated in all 30 locales.
- Moved the chain-conversion report outside the level asset directory so it is
  not included by Flutter's `assets/levels/` bundle pattern.
- See [the release record](docs/releases/V04110_LEVEL_COMPLETION_FLOW.md).

## Historical v0.10.0 package snapshot

The notes below this heading preserve prior release records. Version-specific
counts, setup requirements and validation claims are historical; do not treat
them as current. Use the linked current status above.

**Flutter project:** `okiva`  
**Android applicationId/namespace:** `com.fizosoft.okiva`  
**Status:** Source package, Android build pending on development PC.

## Included

- 400 deterministic, solver-verified prototype levels in four JSON asset packs.
- Levels 1-100: 6x6, 5-9 arrows. Levels 101-400: 7x7, 8-12 arrows.
- 8 directions, 2-8-cell engine support, geometric crossing checks.
- 7 hearts after level 20; free restart; optional rewarded-ad +3 remains disabled until real AdMob is configured.
- **Three help cards**, each starts with 3 free uses and persists locally:
  - Hint: highlights a currently movable arrow.
  - Eraser: removes any selected arrow regardless of blocking.
  - Path Clearer: removes one blocking arrow for the selected arrow.
- Playful menu, cheerful placeholder music and short sound effects.
- Feature-first architecture and focused tests; `main.dart` only bootstraps `OkivaApp`.

## First setup on your Flutter development computer

1. Back up your existing `okiva` project and any progress data. This package was reconstructed from the previously agreed source structure and **regenerates the first 100 layouts**, so in-progress board arrangements will change. It retains the same `level` SharedPreferences key but does not migrate partially completed levels.
2. Extract ZIP to a **fresh** folder named `okiva`.
3. Open terminal in the folder containing `pubspec.yaml`.
4. Run in order:

   ```sh
   flutter doctor -v
   flutter create --platforms=android --org com.fizosoft --project-name okiva .
   flutter pub get
   dart format lib test
   flutter analyze
   flutter test
   flutter run
   ```

5. Confirm both `namespace` and `applicationId` in `android/app/build.gradle.kts` (or `.gradle`) equal `com.fizosoft.okiva`.
6. Android Studio: open the project root, wait for Gradle sync, choose a device and run `lib/main.dart`.

The included widget test pumps `OkivaApp`.

## How help cards work

- Bottom bar displays **İpucu**, **Silgi**, **Yol Aç** and remaining inventory.
- Hint highlights a movable arrow in yellow. It does not remove an arrow.
- Eraser and Path Clearer open an arrow-number selection sheet. Select an arrow by its numeric ID. This is a functional first iteration; direct on-board target selection is planned next.
- Eraser removes the selected arrow. Path Clearer removes one blocker of that arrow; it does not guarantee all blockers are cleared.
- An invalid Path Clearer choice (already unblocked arrow) consumes no card.
- Inventory is saved with `shared_preferences`. Restarting a level does **not** replenish spent cards.
- Initial inventory: 3 of each card. There is not yet an in-game way to earn or purchase more.

## Validation and limitations

- Python generator checks all 400 levels for a valid solution and no starting geometric overlap; pack hashes are in `assets/levels/validation_report.json`.
- No Flutter SDK was available in the authoring environment. The source has not passed a real Flutter compiler, `flutter analyze`, widget tests or Android device run. Run the commands above and share full output if an issue occurs.
- The generator checks exact layouts for duplicates, not rotations/reflections. Difficulty is not yet calibrated with player testing.
- The 7x7 boards currently have 8-12 arrows rather than the full 9-15 design target; further density work depends on readability and valid geometry.
- Help card effects modify the current game state. Partially completed board state is not persisted when the app is killed.
- Real AdMob, RevenueCat, Play Games, daily challenges, achievements, notifications, localization and 3,000 production levels remain pending.
- No FPS/RAM guarantees until measured on target Android devices.

## Testing checklist

1. `flutter analyze` and `flutter test` pass without `MyApp` or widget syntax errors.
2. Home screen play button opens a level; levels 100 and 101 transition from 6x6 to 7x7.
3. Touch response works with one tap on horizontal, vertical and diagonal arrows.
4. Hint highlights a movable arrow and decrements inventory by one.
5. Eraser removes a selected arrow; Path Clearer removes one blocker.
6. Inventory remains decreased after closing and reopening the game.
7. Seven blocked taps after level 20 show the free restart / disabled rewarded ad dialog.
8. Music toggles and background/foreground audio behavior work on a real phone.

## Project files

- `lib/app/okiva_app.dart`: app root.
- `lib/core/theme/palette.dart`: design tokens.
- `lib/features/home/presentation/home_screen.dart`: modular, balanced home screen.
- `lib/features/game/domain/puzzle.dart`: collision and game rules.
- `lib/features/game/data/level_repository.dart`: lazy pack loading.
- `lib/features/game/presentation/`: game UI, Canvas and touch handling.
- `lib/features/helpers/domain/help_inventory.dart`: card inventory and effects.
- `lib/services/`: audio and rewarded-ad boundaries.
- `test/`: widget, geometry, hit testing, help inventory and ads tests.
- `tool/`: deterministic level and audio generators.

## v0.7.0 update: direct help targeting, levels and achievements

- **Silgi**: tap the card, then tap the target arrow directly on the board. No numeric-ID selection sheet. The arrow disappears and the remaining-arrow counter updates immediately.
- **Yol Aç**: tap the card, then tap the blocked arrow. One blocker is removed. If the arrow has no blocker, the card is not consumed; tap another arrow or choose **İptal**.
- The selected help card is highlighted and a yellow active-mode banner offers **İptal**. A second tap on the same card also cancels it.
- The previous stale-arrow rendering bug was caused by mutating `PuzzleGame.remaining` while `CustomPainter.shouldRepaint` saw the same `PuzzleGame` object. The painter now receives a revision counter that increments on every mutation.
- Main menu now has **Bölümler** and **Başarımlar** buttons. The level grid shows completed, unlocked and locked levels. Completed/unlocked levels can be replayed without reducing highest unlocked progress.
- Seven local achievements track level milestones (1, 25, 100, 250, 400), 500 successful moves and 10 hints. These are **local**, not yet Google Play Games achievements.
- Existing `level` progress is migrated: if you had reached level 120, levels 1-119 are treated as completed. Existing level assets remain identical to v0.6.0.
- New tests: `progress_repository_test.dart` and `board_painter_test.dart` cover migration, replay and the stale-repaint regression.

### Recommended verification

1. Back up your existing project, then use this full v0.7.0 source package (not a mixture of v0.6.0 and v0.7.0 Dart files).
2. Run `flutter pub get`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run`.
3. On level 120, activate **Silgi**, tap an arrow, and confirm it disappears on the first tap.
4. Activate **Yol Aç**, tap a blocked arrow, and confirm one blocker disappears and the card count decreases once.
5. Open **Bölümler** and **Başarımlar** from the home screen. Check previously unlocked levels are selectable and locked future levels are not.
6. Replay level 10 and verify your highest unlocked level remains 120.

### Difficulty assessment

The 120th level is a 7x7 prototype board with approximately 8 arrows. The current generator only guarantees a valid solution; it does **not** grade dependency depth or human difficulty. Keep these early levels relatively accessible for now. Before raising difficulty, add measurements for immediate legal moves, dependency chains and forced moves, then playtest around levels 100-200. No existing levels were regenerated in v0.7.0.

**Build caveat:** Flutter SDK is not available in the authoring environment; actual Dart/Flutter compilation and widget tests still need to run on your development PC. Source imports, JSON pack hashes and archive integrity were checked here.

## v0.8.0 changes

- **One-time welcome-back gift:** existing players with saved Silgi/Yol Aç inventories receive **+3 of each**, once only. Existing progress, hint balance and completed levels are not reset. Fresh installs still start with 3 of each.
- **Stable board position:** active help banner now uses a `Stack` overlay rather than inserting a widget into the board's `Column`. Selecting/canceling a card no longer changes the board's layout position.
- **Ayarlar screen:** separate switches for music, effects and reduced motion. Reduced motion shortens movement and celebration animations; settings are saved locally.
- **500 levels:** first 400 asset packs remain unchanged; levels 401-500 are new 8x8 boards with 12-15 arrows. The new generator selects solvable candidate boards using blocking-link count and immediate legal-move count as provisional difficulty signals.
- **Achievement screen:** adds a 500-level milestone. Local only, not Play Games.
- **Difficulty caveat:** existing levels 1-400 are not altered, so level 120 is still an easy early prototype. The new 401-500 set is a first step toward more strategic puzzles, not yet a human-calibrated difficulty curve.

### Tests to run

1. On an existing install with zero Silgi/Yol Aç, launch v0.8.0 and check each receives 3 uses once; restart and ensure it does not grant again.
2. Activate and cancel Silgi while watching the board position. The board must remain fixed.
3. Open Ayarlar and toggle music, effects and reduced motion. Reopen settings and verify persistence.
4. Finish level 400 and verify level 401 opens an 8x8 board.
5. Run `flutter analyze`, `flutter test`, `flutter run` and share any output. Flutter SDK was unavailable in the authoring environment.

## v0.9.0: Difficulty diagnostics, dark theme, first translations

- Added `tool/analyze_difficulty.py` and `assets/levels/difficulty_report.json`, with metrics for all 500 existing levels. **No levels were regenerated** and saved progress keys remain unchanged. See `docs/development/DIFFICULTY_ENGINE.md`.
- Added **System / Light / Dark** theme selector in Settings. Theme preference is stored locally; app background, text, cards and most controls adapt. The board intentionally remains light for arrow contrast.
- Added first-stage localization for **Türkçe, English, Deutsch**, selected in Settings and saved locally. Home screen, core gameplay labels, help card names, tabs and key settings are translated. Some achievement descriptions, dialogs and auxiliary text remain Turkish; full 10-language ARB/gen_l10n rollout is pending.
- Added a shared `AppPreferences` notifier, `S` string dictionary and `Surfaces` semantic color helper, keeping theme and language state out of game rules.
- Added tests for preferences and translation-key completeness.

### Install / upgrade

Use the **full v0.9.0 package**. Back up your existing project, then replace its `lib/`, `test/`, `tool/`, `assets/` and `pubspec.yaml` with the new package. Keep the existing generated `android/` host files and application ID `com.fizosoft.okiva`. On a fresh machine, first run `flutter create --platforms=android --org com.fizosoft --project-name okiva .` in the extracted project root.

Run `flutter pub get`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run`. Verify dark mode, restart persistence, switching to English and German, level 120 progress, help cards and the unchanged 500 levels. Flutter SDK was unavailable in the authoring environment; actual compilation and device checks are required on your PC.

## v0.10.0: Fifteen selectable languages and difficulty indicators

The language selector now offers **15 locales**: Turkish (`tr`), English (`en`), German (`de`), French (`fr`), Spanish (`es`), Portuguese (`pt`), Italian (`it`), Dutch (`nl`), Polish (`pl`), Russian (`ru`), Arabic (`ar`), Japanese (`ja`), Korean (`ko`), Simplified Chinese (`zh`) and Hindi (`hi`). The 26 shared main-interface translation keys have entries in every locale. Language choice persists in `SharedPreferences` and Arabic uses Flutter's RTL layout direction. **This is a first-stage localization, not a claim that every screen is fully translated**: older achievement descriptions, completion dialogs and explanatory texts still require localization and native-speaker review. Before release, migrate to ARB/gen_l10n and review plurals, text overflow, CJK fonts and RTL board interactions.

The level list now reads `assets/levels/difficulty_report.json` and displays a compact **one-, two- or three-dot difficulty indicator** for unlocked levels. Bands are provisional (`score <19`, `19-<29`, `>=29`); they do not change the level order or game mechanics. This file is loaded on demand by the level-list screen, not at app startup. Existing 500 level layouts, progress keys and saved inventories remain unchanged.

### Install and smoke tests

Back up your existing project, replace the complete source/assets/test directories and `pubspec.yaml` with this v0.10.0 package. Preserve generated Android host files and `com.fizosoft.okiva`. Run:

```sh
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

Verify Settings lists all 15 languages, selecting Arabic mirrors UI layout, dark mode still works, the level grid displays difficulty dots, and existing progress remains. Check a narrow Android screen and test the full language menu for overflow. The Flutter SDK is unavailable in this authoring environment, so compilation and device behavior are not yet verified.

## v0.11.0 - Kurulum ve yükseltme

- **600 bölüm**: `pack_001`-`pack_005` v0.10.0 ile birebir aynıdır; `pack_006` 501-600 arası yeni 8x8 bulmacalar içerir (15-17 ok).
- 501-600'de **anahtar/kilit**: elmas simgeli oku kaldırmak, kilitli okun hareket iznini açar. Kilitli okun geometrik yolu da boş olmalıdır. Silgi veya Yol Açıcı kartı bir oku kaldırırsa anahtar durumu yeniden hesaplanır.
- **Beş zorluk kademesi**: Başlangıç, Kolay, Orta, Zor, Uzman. Bölümler sekmesinde filtre çipleri; kilitli bölümler filtre altında da kilitli kalır. Zorluk puanları oyuncu testleriyle kalibre edilmemiştir.
- **20 dil seçeneği**: önceki 15 dile Tayca, Vietnamca, Endonezce, Malayca ve Geleneksel Çince eklendi. Yeni dillerde yalnızca temel arayüz anahtarları çevrilmiştir; eksik anahtarlar İngilizceye düşer. ARB/gen_l10n ve bütün ekran çevirileri yayın öncesi gereklidir.
- Eski ilerlemeyi korumak için aynı uygulama kimliği `com.fizosoft.okiva` ve aynı uygulama verileriyle **güncelleme** yapın; uygulama verilerini temizlemeyin. Mevcut kurulu sürümü kaldırmayın. Android imza anahtarı değişirse güncelleme yerine yeniden kurulum gerekebilir.

### Geliştirme bilgisayarında

```sh
flutter create --platforms=android --org com.fizosoft --project-name okiva .
flutter pub get
dart format lib test
flutter analyze
flutter test
flutter run
```

Flutter SDK bu paket hazırlama ortamında yoktur. **Dart/Flutter derleme, widget testleri ve cihaz davranışı burada doğrulanmamıştır.** Derleme hatasında `flutter analyze` çıktısını paylaşın. Özellikle kilitli ok, yardım kartları, koyu tema, 20 dil ve bölüm filtresini cihazda deneyin.

### Eksikler
- Buz, bağlı ok, döner ok, sabit taş, hasarlı tahta ve hareket sayacı **tasarım aşamasındadır**, henüz oynanışa eklenmemiştir.
- Ödüllü reklam SDK bağlantısı ve mağaza entegrasyonu tamamlanmadı.
- 20 dilin tüm ekranlarda tam çevirisi ve gerçek cihazda RTL/CJK tipografi kontrolleri bekliyor.
- 600 bölümün tamamında çözülebilirlik ve geometrik çakışma Python doğrulamasından geçti; insan zorluk testi yapılmadı.

Rakip ve mekanik karşılaştırması: `docs/development/COMPETITOR_ANALYSIS.md`.

## v0.12.0 and AI continuation

**Read `AGENTS.md` first.** It contains all product decisions, architectural paths, version status, unfinished tasks, exact next steps, testing constraints and release checklist. Keep it updated on every change.

No new level IDs: still 600. Selected existing levels from 50 onward now include key/lock, ice and linked prerequisites. **The geometry and IDs stay the same, but rules of 249 existing levels change.** Saved completion and unlocked level IDs remain; previously completed puzzles can be replayed under new rules.

All 20 locale dictionaries have **32/32 matching keys**. This does **not** yet cover hardcoded dialogs, achievement descriptions and settings detail strings. Full ARB extraction and native linguistic QA remain mandatory.

New `PuzzleSolver` is bounded DFS; return null can mean budget exhaustion, not necessarily impossible. It has not been compiled with Flutter in this environment. Production stone and rotation mechanics are not enabled; see `AGENTS.md`.

## v0.13.0 localization increment
- 25 selectable languages: added Bengali, Urdu, Marathi, Telugu, Tamil.
- 28 additional dialog, achievement and settings labels extracted from hardcoded Turkish into localization keys.
- Each of 25 locale dictionaries now contains 60 keys. `l10n/app_*.arb` mirrors the keys; run `python tool/check_locales.py`.
- **Translation QA is still incomplete**: new extracted labels use provisional English in 24 non-Turkish locales, including the five new languages. Replace with native translations and verify RTL/line wrapping before release. Runtime still uses `S`; ARB files are staged for a later `gen_l10n` switch.
- No changes to 600 levels or player progress.

## v0.14.0 translation completion
- Completed target-language drafts for all 28 formerly English-only UI strings in 23 other languages. All 25 languages now have 60 translated UI keys, including game dialogs, achievements, help actions and settings descriptions.
- Run `python tool/check_locales.py` and `python tool/check_translation_quality.py` to verify 25 ARB files and their runtime dictionary counterparts.
- Translation coverage is complete for the current 60-key catalog, but native-speaker linguistic review and device layout checks are still required before publishing.
- No level or gameplay changes. Flutter `gen_l10n` is still staged rather than wired into runtime.


## v0.15.0 gen_l10n migration (pending Flutter verification)
- Source-based Flutter gen_l10n configured for 25 locales, 60 keys and typed winBody placeholder.
- UI now uses AppLocalizations delegates and typed getters.
- Verify: flutter pub get, flutter gen-l10n, dart format lib test, flutter analyze, flutter test, flutter run.
- Do not mark as compiled until real Flutter tests pass. Level assets and saved progress are unchanged.

### v0.15.0 solver validation
`PuzzleSolver.analyze` now distinguishes `impossible`, `limitReached`, and `unsupported` from `solved`. This is a bounded offline solver, not a guarantee for boards with more than 24 arrows. See `AGENTS.md` for pending tests and mechanics.


## v0.16.0 development update
- 700 levels total: original 1-600 unchanged, new 601-700 are horizontal reflections of 501-600 with one extra thaw action; not independently player-calibrated. Existing level IDs and saved progress keys preserved.
- Admin preview: `flutter run --debug --dart-define=OKIVA_ADMIN=true`; only debug builds, levels unlocked for preview, completion does not persist. Never enable in release. Default is off.
- Solver: BigInt bitset memoization, explicit search budget, up to 50 arrows (not a promise of fast solving for every board). Asset pack future cache added.
- Monetization: safe disabled interfaces only. See `docs/development/MONETIZATION_PLAN.md`; no real AdMob/RevenueCat SDK or keys configured.
- Performance/Flame decision: see `docs/development/PERFORMANCE_ENGINE_DECISION.md`.
- Pending: real Flutter `gen-l10n`, analyze, test, device benchmark, SDK integration and consent, 25-language QA, solver verification for all 700 levels, admin release audit.


## v0.17.0 handoff
- **900 total levels**: 1-700 unchanged; 701-800 use 9x9 and one frozen prerequisite arrow; 801-900 use 10x10 and two frozen chained prerequisite arrows. These are geometry-derived prototypes, not 200 independently authored layouts. New pack files `pack_008.json` and `pack_009.json`.
- Rewarded AdMob adapter uses official test IDs in debug, no fake rewards; user-earned callback required. `google_mobile_ads` added to pubspec; see `docs/development/ADMOB_SETUP.md` for mandatory native manifest setup after Flutter create and real IDs via local JSON.
- RevenueCat purchases remain unconfigured and disabled; do not conflate AdMob app IDs with rewarded ad unit IDs.
- 25 locale dictionaries unchanged; all new user-visible copy must be localized before release.
- Pending: compile and test with Flutter >=3.38.1, Android native setup, ad device test, full 900-level solver check, genuine new mechanics, consent/UMP, performance profiling and store setup. Debug-only admin mode must never unlock release levels.


## v0.18.0 handoff
- 900 levels remain. Rebalanced 101-400 with 225 new thaw steps (every fourth level kept as relief); swapped 20 early 8x8 layouts with easier later layouts to soften 401 transition. Level IDs and progress keys unchanged, but replay content differs.
- Play Games: opt-in `games_services: 4.1.1` bridge, ten proposed standard achievement milestones, local 750/900 achievement cards. Actual Console IDs/OAuth/SHA-1 required; see `docs/development/PLAY_GAMES_SETUP.md`.
- Code review and SDLC release gates in `docs/development/CODE_REVIEW.md`; integration is NOT device-verified.


## v0.19.0 development handoff
- 1,000 levels; 901-1000 are 11x11 prototypes derived from 801-900 plus one independent frozen prerequisite arrow. Existing 1-900 packs untouched. This is a content scaffold, not an independently authored new puzzle family.
- Five beta locale selections (fa, sw, uk, fil, ro) bring selectable count to 30; **new ARBs contain English fallback** pending translation. See `docs/development/LOCALIZATION_STATUS.md`.
- Flutter/Play Games/AdMob integration tests postponed by user. Do not claim device validation.


## v0.20.0 checkpoint
- All 1,000 levels passed an independent Python dependency/geometry solver (see `LEVEL_VALIDATION_V020.json`). Flutter/Dart runtime tests still pending.
- Five beta locales gained 24 translated core labels each; 36 other keys per language remain English fallback and require native QA. See `docs/development/LOCALIZATION_STATUS.md`.
- No new levels or mechanics in this release. AdMob and Play Games device testing remains deferred.

## v0.21.0 development checkpoint
- 1000 levels unchanged from v0.20.0; previous independent Python solver validation remains applicable, but no Dart/Flutter execution was performed.
- Completed 180 remaining draft translations across fa/sw/uk/fil/ro (36 each); all 30 ARB files have 60 aligned keys. Native linguistic QA and device RTL/layout testing pending.
- Next: design static obstacle, damaged-cell and rotating-arrow rules together with Dart solver and renderer tests BEFORE generating further levels. Preserve existing save keys and debug-only admin mode.
- Play Games, AdMob device tests and real purchases still deferred until user's build environment is available.

## v0.22.0 fixed-stone mechanic foundation
- Existing `stones` JSON cells now block only the forward exit ray from an arrow tip, instead of being simulated as a fake 2-cell arrow.
- BoardPainter draws stone cells as fixed blocks. PuzzleGame validates stone bounds, duplicates, and overlapping arrow cells.
- Added `test/stone_mechanic_test.dart` for blocked, unblocked and invalid stone cases. Test source written, not executed: Flutter/Dart SDK unavailable.
- Existing 1000 levels are unchanged; no stone levels added yet. Do not advertise the mechanic as deployed in gameplay until stone levels are generated and solver + device tests pass.
- Next: build validated stone level generator, update difficulty metrics, then damaged tiles and rotating arrows with corresponding solver state.

## v0.23.0 stone placement checkpoint
- Exactly 50 even-numbered levels 902-1000 received 1-2 permanent stone cells, selected off all arrow forward exit rays; no arrow geometry or previous 900 packs changed.
- These are **nonblocking visual/spatial placements**. They do not increase solution depth or create new decisions; do not claim they make puzzles harder.
- `STONE_PLACEMENT_REPORT.json` contains the changed IDs and rule. Static checks cover cell bounds, arrow overlap and all exit rays; Dart solver, Flutter build and device UI remain untested.
- A truly strategic blocker must be removable, switchable or paired with rotation. Next implement rotating arrows or breakable cells with a stateful solver before more level generation.

## v0.24.0 breakable stone prototype
- `mechanics.breakableStones`: cell coordinates, two free taps (crack then remove). This is independent of the 7-life system and does not consume a helper card.
- `PuzzleGame` tracks cracked/destroyed cells; exit collision checks intact breakable stones; `BoardPainter` draws cracked and intact states; board taps prioritize stone centers.
- `PuzzleSolver` includes two break actions per stone, uses negative action IDs `-(index+1)`, and includes break-state bits in visited keys; maximum 12 breakable stones supported.
- 10 existing odd-numbered levels 951-969 now include one breakable cell in an arrow exit ray. After breaking it, the original arrow geometry and puzzle remain. See `BREAKABLE_STONE_REPORT.json`.
- Tests added in `test/breakable_stone_test.dart`, but Flutter/Dart SDK is unavailable and tests have NOT run. Geometry and JSON checks only. Need actual `flutter analyze`, `flutter test`, device tap testing and full Dart solver verification before release.
- Next: UI tutorial in all 30 locales, performance tests, mechanism-specific difficulty scoring, and rotating arrows.

## v0.25.0 tutorial, difficulty and rotating-arrow checkpoint
- Added two tutorial strings to all 30 ARBs (`breakableTutorial`, `rotatingTutorial`); total 62 keys each, native review and RTL/overflow tests still pending. GameScreen displays one-time localized SnackBars for the first encounter, tracked in SharedPreferences.
- DifficultyRating has provisional `breakActions` (+1.5 per tap) and `rotateActions` (+2 per turn) components. `difficulty_report.json` now annotates affected levels; score is NOT human-calibrated and existing dependencyDepth is unchanged.
- Rotatable arrows reverse 180 degrees in place (same occupied cells). Blocked tap rotates without losing life; if already clear, tap removes. PuzzleSolver tracks orientation in visited states, branches on rotation, and restores state during backtracking.
- Levels 981, 985, 989, 993, 997 mark one arrow rotatable without altering geometry. Rotation is optional in these trial levels; a forced-rotation puzzle remains pending solver/device validation.
- Added rotation and difficulty Dart tests; **not executed** because Flutter/Dart SDK unavailable. Full solver, visual, interaction, performance, Play Games, AdMob and real-device tests remain pending.
- Before release verify `flutter gen-l10n`, `flutter analyze`, `flutter test`, and rotate/crack gestures. See `MECHANICS_V025_REPORT.json`.

## v0.26.0 early mechanic rollout and achievements
- Early breaks: 20, 26, 38, 72, 95, 165, 235, 310, 360, 410, 600, 760. Early optional rotations: 32, 44, 85, 140, 190, 330, 450, 650, 820. Forced combined candidates: 48, 55, 110, 125, 205, 270, 470, 520. See `EARLY_MECHANICS_REPORT.json`. Existing arrow geometry and level IDs unchanged; puzzle mechanics on these levels have changed.
- New local achievements track distinct levels with stone breaks (1), rotations (3), and completed combined mechanic levels (2). 3 new localized achievement titles in all 30 ARBs (65 keys each). ProgressRepository preserves old save keys and adds separate mechanism lists; debug admin events excluded. Optional Play Games IDs configured by environment variables, not real console setup.
- Difficulty report adjusted with provisional mechanic action costs, not human-calibrated.
- Static geometry, 1000 level IDs and ARB parity checked. Flutter/Dart solver and widget tests NOT executed; real gameplay and progression migration need verification.
- Important: user previously completed early levels may replay them with changed rules. Do not silently reset progress.


## v0.27.0: Kademeli başarım ödülleri
- 18 tek seferlik ödül eşiği: tamamlanan bölümler 10/25/100/250/500/1000; taş kırılan farklı bölümler 1/3/10/25; döndürülen farklı bölümler 1/3/10/25; birleşik mekanikle biten farklı bölümler 1/2/5/10.
- Başarımlar sekmesinde ödül kartı, ilerleme çubuğu ve talep düğmesi. Ödül: ipucu, silgi veya yol temizleyici kartından 1-3 adet.
- Ödül hakkı `achievement_reward_claims_v1` listesinde tek seferlik kaydedilir; mevcut yardım kartı bakiyesi değişmeden bonuslar hak defterinden hesaplanır. Harcanan ödüller `achievement_reward_spent_*` sayacına kaydedilir. Admin modunda talep kapalıdır.
- 30 ARB dosyasında `claimReward` ve `rewardClaimed` anahtarları eklendi. Flutter gen-l10n, analiz ve cihaz testleri henüz çalıştırılmadı.
- Bilinen sınır: oyunda önceden açılmış yardım envanteri ödül talebinden sonra yeniden yüklenmelidir; oyun ekranına geri dönüş testi gerekli. SharedPreferences tek cihaz içindir; bulut senkronizasyonu yoktur.


## v0.27.0: Kademeli başarım ödülleri
- 18 tek seferlik ödül eşiği: tamamlanan bölümler 10/25/100/250/500/1000; taş kırılan farklı bölümler 1/3/10/25; döndürülen farklı bölümler 1/3/10/25; birleşik mekanikle biten farklı bölümler 1/2/5/10.
- Başarımlar sekmesinde ödül kartı, ilerleme çubuğu ve talep düğmesi. Ödül: ipucu, silgi veya yol temizleyici kartından 1-3 adet.
- Ödül hakkı `achievement_reward_claims_v1` listesinde tek seferlik kaydedilir; mevcut yardım kartı bakiyesi değişmeden bonuslar hak defterinden hesaplanır. Harcanan ödüller `achievement_reward_spent_*` sayacına kaydedilir. Admin modunda talep kapalıdır.
- 30 ARB dosyasında `claimReward` ve `rewardClaimed` anahtarları eklendi. Flutter gen-l10n, analiz ve cihaz testleri henüz çalıştırılmadı.
- Bilinen sınır: oyunda önceden açılmış yardım envanteri ödül talebinden sonra yeniden yüklenmelidir; oyun ekranına geri dönüş testi gerekli. SharedPreferences tek cihaz içindir; bulut senkronizasyonu yoktur.


## v0.28.0 Ödül animasyonu ve canlı bakiye
- Başarım talebinde 280 ms fade/scale ödül penceresi (erişilebilirlikte animasyon kapatılır).
- `AchievementRewards.balanceRevision` bildirimi açık oyun ekranında yardım envanterini yeniler. Kart kullanımı öncesi bakiyeler tekrar okunur.
- Senior kod incelemesi sonraki adım; Flutter SDK ve widget testleri bu ortamda çalıştırılamadı.


## v0.29.0 Kod incelemesi
- `docs/releases/CODE_REVIEW_V029.md`: risk temelli senior review, SDLC kapıları ve açık teknik borçlar.
- Reward claim ve yardım kartı harcama işlemlerinde aynı isolate için yarış koruması; stale envanter regresyon testleri.
- Flutter/Dart derlemesi yapılmadı.


## v0.30.0 EconomyStore
- Yardım kartı bakiyesi, kazanılmış ödüller ve harcanmış ödüller tek `okiva_economy_v1` JSON kaydına taşındı. Eski kayıtlar ilk erişimde içeri alınır ve silinmez.
- Tek isolate'de işlemler sıralanır. Bozuk kayıtlar sıfırlanmaz; hata yükseltilir. `docs/development/ECONOMY_MIGRATION.md` detayları içerir.
- Bu SharedPreferences tabanlı yapı SQLite transaction veya güvenli sunucu ekonomisi değildir. Flutter testleri ve gerçek yükseltme testleri bekliyor.


## v0.31.0 Yardım işlemleri refactoring
- `HelpActionService` oyun kuralları, hedef doğrulama ve kart harcamasını `GameScreen` dışına çıkardı.
- UI yalnızca envanter yenileme, bildirim, animasyon ve ilerleme sayaçlarını yönetiyor.
- `_helpBusy` artık ilk asenkron çağrıdan önce açılıyor; çift dokunma engeli güçlendirildi.
- İki birim test senaryosu eklendi: boş tahtada ipucu ve geçersiz silgi hedefi.
- 1000 bölüm, 30 dil ve ekonomi kayıt formatı değiştirilmedi. Flutter/Dart derleme doğrulaması bekliyor.


## v0.32.0 İlerleme servisinin ayrıştırılması
- `GameProgressService`: hamle, ipucu, mekanik ve bölüm tamamlama kayıtları `GameScreen` dışına taşındı.
- Google Play Games eşitlemesi yerel kayıt tamamlandıktan sonra isteğe bağlı başlatılır; ağ hataları oyunu engellemez.
- İki test senaryosu eklendi. Animasyon render sistemi ölçüm olmadan değiştirilmedi (KISS/YAGNI).
- 1000 bölüm, 30 dil, 18 ödül ve EconomyStore formatı korundu. Flutter/Dart testleri çalıştırılmadı.


## v0.33.0 Animasyon performansı
- `BoardPainter` ve `CelebrationPainter`, `CustomPainter(repaint: animation)` ile doğrudan animasyon tick'lerini dinliyor.
- Her karede tüm `GameScreen` için `setState` kaldırıldı; tahta ve kutlama katmanları ayrı `RepaintBoundary` kullanıyor.
- Yeni widget testi ve `docs/releases/ANIMATION_PERFORMANCE_V033.md` ölçüm planı eklendi. Gerçek FPS/cihaz ölçümü henüz yok.
- 1000 bölüm, 30 dil ve ekonomi kayıtları değişmedi.


## v0.33.1 Yerelleştirme derleme düzeltmesi
- Dart anahtar sözcüğü `continue`, tüm 30 ARB dosyasında `continueButton` olarak yeniden adlandırıldı.
- `GameScreen` AppLocalizations çağrısı ve eski sözlük anahtarı güncellendi.
- Flutter `gen-l10n` ve derleme testi geliştirme bilgisayarında çalıştırılmalı.


## v0.34.0 Oyun arayüzü
- Ana ekran sadeleştirildi: ses/efekt kontrolleri ayarlara taşındı; Nasıl Oynanır eklendi.
- Anahtar oku ◆ yerine 🔑 emojisiyle işaretleniyor.
- `HowToPlayScreen` 8 mekanik kuralını açıklıyor; ayarlar renkli kartlar ve tema çipleriyle yeniden tasarlandı.
- 30 ARB dosyasında 9 yeni anahtar bulunuyor; Türkçe, İngilizce, Almanca, İspanyolca ve Fransızca taslakları hazır, diğer 25 dilde İngilizce fallback var.
- Board painter testine eksik Flutter animation importu eklendi.
- Flutter SDK ile derleme ve ekran testleri henüz çalıştırılmadı.


## v0.35.0 chain rule
See `docs/releases/CHAIN_RULE_V035.md`. Synchronized two-arrow groups implemented at domain/painter level; level rollout and Flutter tests remain gated.


## Documentation
See [documentation index](docs/INDEX.md) for release notes and development guides.


## v0.37.0
Full project now contains 1,500 level JSON entries and a Market screen linked from Home. See `docs/releases/V037_FULL_PROJECT.md` and `docs/development/MARKET_INTEGRATION.md`. The 20 achievement reward milestones are sourced from `AchievementRewards`; no timed hint refill exists. Card purchase and rewarded-ad grants remain disabled pending SDK verification. Flutter build and device testing outstanding.

### Market monetization v0.38.0
See `docs/development/MARKET_BILLING_V038.md` for Google Play product IDs, secure backend contract, build configuration and release blockers.

## Historical v0.39.0 release and audit

The current release separates Levels and Achievements routes. The project-wide
audit, fixed regressions, validation results and prioritized follow-up plan are
in [PROJECT_AUDIT_V039.md](docs/development/PROJECT_AUDIT_V039.md); historical
release notes remain unchanged below their version headings.
