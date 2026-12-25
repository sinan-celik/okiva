> **GÜNCEL DURUM (v0.41.10+53, 25 Aralık 2026):** 1.500 bölüm, 30 locale, 89 ARB anahtarı ve 20 yerel başarım ödülü. Tüm bölümler Python ve Dart çözücülerinde geçti; 388 eski bağlantı iki oklu ayrık zincirlere dönüştürüldü (304 yerleşim korundu, 84 zincir oku yeniden konumlandı). Bölüm tamamlamada kaydetme, hataya bağlı geçici yıldızlar, kutlama ve animasyonlu geçiş eklendi. RevenueCat kurulumu önceliklidir; Play Games Console ve Firebase Messaging sonraki işler. Analytics/Crashlytics için kamuya açık politika URL'si, yayıncı adı ve gizlilik iletişim adresi eksik; mevcut kapalı varsayılan korunuyor. Taslak `docs/privacy/PRIVACY_POLICY_DRAFT.md` yayımlanmaya hazır değil. Türkiye + AB/AEA gereklilikleri doğrulanmalı; kolay kapatma ve izinden bağımsız hediye ilkeleri korunmalı. Ayrıntı: `docs/development/CURRENT_STATUS.md`.

# OKIVA: Agent handoff and single-source project ledger

> **MANDATORY FOR EVERY AI AGENT:** Read this document, `README.md`, `docs/development/PROJECT_SPEC.md`, `docs/development/CURRENT_STATUS.md`, `docs/development/PROJECT_AUDIT_V039.md`, `docs/development/COMPETITOR_ANALYSIS.md`, `docs/development/DIFFICULTY_ENGINE.md`, and relevant source/tests before modifying the project. Update current-status docs and the validation report when behavior or release status changes; update the README and specification on releases. Never claim Flutter tests passed without executing them. Do not silently discard user progress or overwrite working code. Maintain exact completed, blocked and next-step notes. Follow the mandatory append-only change-log and versioning rules below.

## Change-log and versioning rules
- For every meaningful code, configuration, or release-status change, append a dated entry to a new versioned release note under `docs/releases/`; never overwrite, delete, or silently rewrite an earlier release note or changelog entry.
- Increment both the package version and build number in `pubspec.yaml` for each such change. Keep the current version synchronized in `README.md`, `docs/development/PROJECT_SPEC.md`, `docs/development/CURRENT_STATUS.md`, and this file.
- Append the newest entry to the current changelog sections in `README.md`, `PROJECT_SPEC.md`, and this file. Preserve all older entries and add the release note to `docs/INDEX.md`.
- Record what changed, the date/version, exact validation commands and their actual outcomes, plus any remaining blockers. Never mark a check as passed until it has been run.
- Keep local ignored configuration out of Git; document the file path and setup required on another checkout without publishing private credentials.
- Match validation to the change: documentation-only updates do not need a Flutter build; level-data edits need the relevant corpus/solver checks; Dart changes need analyzer and focused tests. Use debug builds/device tests for native integration and reserve release APK/AAB builds for release candidates or changes specifically affecting release packaging/signing.

## Identity and immutable decisions
- Product: **OKIVA**, organization **Fizosoft**, Flutter package/project `okiva`, Android application ID `com.fizosoft.okiva`.
- User: Sinan Çelik; may also build and test on a separate computer. The current workspace has Flutter/Dart; verified toolchain details are recorded below.
- Android-first, 8-direction arrow puzzle; arrows 2-8 cells; boards 6x6 to 12x12; **3,000 levels target**, current **1,500**. Do not increment level count until mechanisms, solver and UI are tested.
- No time limit. First 20 levels unlimited lives; thereafter **7 lives** per attempt. When empty: free restart or optional rewarded advertisement for **+3 lives**, retaining board. Do not auto-restart or force ads.
- Hint, eraser and path-clearer cards use **activate then tap target arrow**; never enter arrow numbers. Card activation must **not shift the board**. Card inventory persists.
- 5 difficulty bands, level-list tier filters, achievements, settings, light/dark/system theme, reduced motion, music/effects controls.
- **30 locale choices** use Flutter ARB/gen_l10n with 89 keys. Key parity is checked; native linguistic review, RTL and small-screen QA remain required.
- Market supports callback-gated rewarded helper-card grants and RevenueCat consumables. Purchases remain fail-closed until a RevenueCat public Android SDK key and matching products are configured; local claims do not provide cross-device recovery or refund reconciliation. Do not award fake ad rewards. Preserve performance, small memory footprint and first-tap arrow hit accuracy.

## Current version and status (v0.41.10+53)
- **1,500** level assets in 15 packs. Board-size ranges: 1-100 (6x6), 101-400 (7x7), 401-700 (8x8), 701-800 (9x9), 801-900 (10x10), 901-1250 (11x11), 1251-1500 (12x12).
- Active mechanics include key/lock, ice, fixed and breakable stones, rotation, and synchronized two-arrow chains. Every chain group is exactly two distinct arrows, arrows occur in at most one group, and both members display `⛓`. No non-empty `linkedArrows` remain. Preserve all level IDs and progress/economy keys.
- `assets/levels/validation_report.json` summarizes all 1,500 levels. After v0.41.9, independent Python solving passed 1,500/1,500 (23,546 states); Python replay proof also covers new levels 1001-1500.
- `l10n/` and generated `lib/core/localization/generated/` contain 30 locales with 89 ARB keys. Runtime localization uses ARB/gen_l10n only.
- Verified on Flutter 3.47.0 / Dart 3.13.0: `flutter gen-l10n`, `dart format lib test integration_test` (104 files, 0 remaining changes), `flutter analyze`, 80 Flutter tests and `flutter build apk --debug` passed after the `material_ui` migration, formatting alignment and v0.41.9 chain changes. The exact Flutter 3.50 SDK from the supplied analyzer output is not installed in this workspace. The build warns that `games_services` uses Kotlin Gradle Plugin, which Flutter plans to stop supporting in a future release. A physical-device integration smoke test tapped both members of the level 1001 synchronized group and verified both were removed. This does not verify broader gameplay/readability or production services.
- RevenueCat `purchases_flutter` replaces direct `in_app_purchase`; product prices come from RevenueCat's non-subscription product query. No public key or live products are configured.
- RevenueCat is configured without an app-supplied user ID, so its SDK uses an anonymous App User ID; no OKIVA membership is needed. Local consumable balances do not provide cross-device or reinstall recovery.
- Firebase Analytics/Crashlytics are configured for the `okiva-game` Android project and gated by explicit, default-off consent. Live events and Crashlytics reports remain device-unverified.
- Target telemetry policy is default-on only after accurate privacy/Data safety disclosures and applicable regional requirements are validated. Until the public policy URL and Türkiye + EU/EEA review are ready, collection remains disabled by default. Never obstruct opt-out or tie a gift to consent.
- A privacy-policy draft exists at `docs/privacy/PRIVACY_POLICY_DRAFT.md`; it has unresolved publisher/contact, retention, SDK and regional-review placeholders and is not for publication. Current telemetry remains disabled.
- New installs already receive 3 of each helper card. This starter balance is for everyone and is not conditional on telemetry.
- App and test Material imports use `material_ui`; localization delegates use the new package at runtime. Dart minimum is 3.13. The generated localization file's deprecation is narrowly suppressed because the current upstream `gen-l10n` template still emits legacy delegates.
- Dart replay now covers all 1,500 levels, including 722 chain-enabled levels / 849 groups; painter and hit testing have focused regressions. Level 1001 was also verified on a connected Samsung device, tapping each group member in turn. Broader physical-device readability/gameplay QA remains open.
- Android scaffold uses AdMob app ID `ca-app-pub-9577898832448553~3100157549`; ignored `config/ads.prod.json` contains rewarded unit `ca-app-pub-9577898832448553/2638278065` and interstitial unit `ca-app-pub-9577898832448553/3794437901`. Debug uses Google's official test units. Interstitials are gated to every fifth unique completion after 100 and a shared five-minute full-screen cooldown; physical-device ad verification remains pending. No ad-free entitlement is configured. iOS scaffold is absent.
- The v0.41.7+50 release crash was isolated to R8 removing a reflectively constructed Room database constructor. `android/app/proguard-rules.pro` now keeps Room database constructors. Version 0.41.8+51 release APK built and launched on Samsung SM A546E (Android 16 / API 36); WorkManager initialized and `MainActivity` remained resumed. App data was not cleared.
- The first release build attempt exhausted native memory with the default 8 GB Gradle heap on this 7 GB host. Gradle heap/metaspace limits are now 4 GB/2 GB; a retry using JDK 17 built successfully. Flutter's global JDK selection was restored afterward. The APK is still debug-signed and is not ready for Play publication.
- v0.41.9+52: all 1,500 levels are solved/replayed in Python and Dart. The 388 migrated legacy-linked levels produce 488 groups; 304 retained layout and 84 had chain-member positions adjusted. The full level-ID/group report is `tool/chain_conversion_report.json` and is outside Flutter's bundled assets; 722 total levels contain 849 groups.
- v0.41.10+53 replaces the completion dialog with a saved-once celebration/result panel, temporary 1-3-star rating and explicit next/replay/menu actions. A successful next action runs the existing interstitial policy before the 500 ms board transition; reduced motion uses fades. Completion panel and board transition live in separate widgets.

## Current work and exact next actions
1. **Highest integration priority — RevenueCat:** configure its Android app,
   connect Google Play, set up `okiva_hint_5`, `okiva_eraser_5`, and
   `okiva_path_clearer_5`, and provide only the public Android SDK key through
   ignored local config. Verify Test Store and Play closed-track cases; keep
   purchases disabled until products are returned. Never add an `sk_...`
   secret to the app or Git. Add webhook-backed recovery/refund handling before
   promising cross-device entitlements.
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
   This is a future gate, not a claim that OKIVA is release-ready.
5. **Optional difficulty/content exploration:** consider easing/hardening
   selected existing levels and combinations involving chains, ice or stones.
   Preserve level IDs and progress; validate shipped changes with solver,
   replay, difficulty and gameplay checks. Do not increase level count based
   only on this proposal.
6. **Firebase privacy/telemetry:** Analytics and Crashlytics remain
   default-off, revocable and controlled by a shared Settings consent.
   `OKIVA_FIREBASE_ENABLED` is also false by default and the Android manifest
   disables collection. Always-on collection broadens usage and diagnostic/
   device-data collection and needs an explicit product decision, privacy
   review and aligned Play disclosures.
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
- v0.41.5+48 is a documentation/planning checkpoint: no runtime code or level
  assets changed, so no Flutter build or tests were run.

## Source map
| Path | Responsibility |
|---|---|
| `lib/main.dart`, `lib/app/okiva_app.dart` | bootstrap, locale/theme, app root |
| `l10n/`, `lib/core/localization/generated/` | ARB source and generated localization |
| `lib/core/settings/app_preferences.dart` | persistent theme/locale |
| `lib/features/game/domain/puzzle.dart` | geometry, rule state and arrow moves |
| `lib/features/game/domain/puzzle_solver.dart` | bounded offline state solver |
| `lib/features/game/data/level_repository.dart` | asset level loader |
| `lib/features/game/data/difficulty_repository.dart` | 5-tier ratings |
| `lib/features/game/presentation/game_screen.dart` | play loop, lives, helpers, UI |
| `lib/features/game/presentation/board_painter.dart` | board and arrow rendering |
| `lib/features/progress/` | level filters, achievements and persistence |
| `lib/features/helpers/` | consumable help cards |
| `lib/features/market/data/revenuecat_store.dart` | RevenueCat SDK adapter boundary |
| `lib/services/app_telemetry.dart` | consent-gated Firebase Analytics and Crashlytics |
| `android/app/proguard-rules.pro` | R8 keep rules for reflectively created Room databases |
| `android/gradle.properties` | Android Gradle memory limits |
| `lib/features/settings/` | sound/theme/language preferences |
| `assets/levels/difficulty_report.json` | score and dependency metrics |
| `assets/levels/validation_report.json` | all 1,500 level solver/checksum summary |
| `tool/chain_conversion_report.json` | migrated level IDs, groups and repositioned layouts; excluded from APK assets |
| `tool/verify_all_levels.py` | reproducible full-corpus Python solver gate |
| `tool/convert_linked_arrows_to_chains.py` | deterministic legacy link conversion |
| `tool/test_chain_level_data.py` | all-pack chain invariants and solver gate |
| `tool/generate_levels.py`, `tool/analyze_difficulty.py` | generation and analysis |
| `test/` | Dart and widget regression tests |
| `lib/features/game/presentation/level_completion_panel.dart` | animated level result panel and temporary star rating |
| `lib/features/game/presentation/level_transition.dart` | board slide/fade and staggered arrow arrival |

## v0.41.8+51 Android release startup fix — 25 December 2026
- Reproduced the v0.41.7+50 release-only WorkManager startup crash; the
  unminified debug build launched successfully on the same device and data.
- Added a focused R8 rule to retain Room-generated database constructors and
  reduced Gradle JVM limits to fit this 7 GB host.
- Diagnostic v0.41.7+50 `flutter build apk --debug` passed and launched on
  the same device with existing app data. The v0.41.8 production-config release
  build initially failed with the 8 GB heap, then passed with JDK 17 and the
  4 GB heap.
- Installed release version 0.41.8+51 on Samsung SM A546E (Android 16 / API
  36): Firebase initialization succeeded, WorkManager initialized and
  `MainActivity` remained resumed without a fatal exception. User app data was
  preserved.
- `git diff --check` and `python tool/static_quality.py` passed. Dart analyzer
  and tests were not run because no Dart behavior changed. The APK remains
  debug-signed; production signing and broader device QA are still pending.
- Full record: `docs/releases/V0418_ANDROID_STARTUP_FIX.md`.

## v0.41.9+52 synchronized chain migration — 25 December 2026
- Converted 388 legacy-linked levels into disjoint two-arrow groups: 304
  unchanged layouts, 84 repositioned chain arrows. The report lists all IDs
  and selected pairs; the 1,500-level corpus now contains 849 groups and no
  non-empty legacy link maps.
- Both group members render `⛓`; chain connectors remain visible. Force removal,
  Eraser and Path Clearer remove/animate both arrows; a card is spent once and
  successful-arrow progress is counted once per removed member.
- `python tool/verify_all_levels.py --write-report` solved 1,500/1,500
  (23,546 states); Python unittest passed 13 tests; `flutter analyze` passed;
  `flutter test` passed 80 tests; `dart format --output=none --set-exit-if-changed lib test integration_test` reported 104 files/0 changes; `python tool/analyze_difficulty.py`, `python tool/static_quality.py`, and `git diff --check` passed.
- Physical-device QA for the newly repositioned layouts remains pending. Full
  record: `docs/releases/V0419_SYNCHRONIZED_CHAINS.md`.

## v0.41.10+53 level completion flow — 25 December 2026
- Replaced the win dialog with a roughly 700 ms board celebration, a springing
  localized result panel and a 0/1-2/3+ mistake rating of 3/2/1 temporary
  stars. Completion is persisted once before the panel appears.
- Next-level input is locked against double taps. If eligible, the existing
  interstitial policy runs after the explicit Next action and before the
  500 ms outgoing/incoming board animation. Replay, main-menu, final-level,
  admin and Android back behavior remain explicit.
- Reduced motion skips particles, board bounce, slide and arrow-drop effects
  in favor of short fades. Five completion strings are localized in all 30
  ARBs; the level conversion report moved outside the bundled asset folder.
- Exact validation outcomes and remaining device QA are in
  `docs/releases/V04110_LEVEL_COMPLETION_FLOW.md`.

## v0.41.7+50 privacy policy draft — 24 December 2026
- Added an implementation-based, explicitly unpublished privacy-policy draft with unresolved publisher, contact, retention, SDK and regional review details.
- Kept Analytics/Crashlytics collection unchanged and disabled until a public policy and Play Data safety disclosures are accurate and Türkiye + EU/EEA requirements are verified.
- `git diff --check` and `python tool/static_quality.py` passed. Documentation-only; no Flutter build or tests were run.
- Full draft: `docs/privacy/PRIVACY_POLICY_DRAFT.md`.

## v0.41.7+50 privacy policy draft — 24 December 2026
- Added an unpublished, implementation-based privacy draft with clear placeholders for publisher/contact and unverified data handling.
- Current Firebase collection remains disabled until the policy, disclosures and regional checks are complete.
- `git diff --check` and `python tool/static_quality.py` passed; no Flutter build/tests were run.
- See `docs/privacy/PRIVACY_POLICY_DRAFT.md`.

## v0.41.6+49 telemetry policy decision — 24 December 2026
- Recorded the user's preference for Analytics and Crashlytics to default on only after disclosures are ready; current default-off behavior remains until a public policy URL and Türkiye + EU/EEA requirements are verified.
- Consent opt-out must remain easy to access. Never make the consent prompt non-dismissible or condition a starter gift on telemetry acceptance.
- Confirmed RevenueCat uses its SDK-generated anonymous App User ID without an OKIVA membership; cross-device/reinstall recovery remains unsupported for local consumable balances.
- Confirmed the existing three-of-each-card starter balance is universal; no additional gift was introduced.
- `git diff --check` and `python tool/static_quality.py` passed. Documentation-only status update; no Flutter build or tests were run.
- Full decision: `docs/releases/V0416_TELEMETRY_POLICY.md`.

## v0.41.5+48 roadmap checkpoint — 24 December 2026
- Recorded RevenueCat configuration as the highest-priority integration;
  purchases remain fail-closed until configured and tested.
- Recorded Play Games setup, Firebase Messaging notifications, and store/
  release preparation as upcoming work.
- Recorded optional level difficulty and chain/ice/stone tuning as a proposal;
  no level assets or gameplay changed.
- Kept Analytics/Crashlytics default-off pending privacy review and added
  scoped validation guidance instead of requiring release builds for every
  change. `git diff --check` and `python tool/static_quality.py` passed.
  Documentation-only checkpoint; no Flutter build/tests were run.

## v0.41.4+47 change log — 24 December 2026
- Added production Android interstitial unit `ca-app-pub-9577898832448553/3794437901` in ignored `config/ads.prod.json`; debug continues to use Google's test interstitial.
- Interstitials are eligible after 100 unique completed levels, every 5 unique completions, only between successful levels, with a five-minute cooldown shared with rewarded ads.
- Unavailable interstitials are skipped; no ad-free entitlement or purchase exemption is currently implemented.
- Added consent-gated Analytics impressions and policy tests; bumped package version to `0.41.4+47`.
- `flutter analyze`, all 75 Flutter tests, `python tool/static_quality.py`, and the production-config release build passed; details are in `docs/releases/V0414_INTERSTITIAL_ADS.md`.

## v0.41.3+46 current change log — 24 December 2026
- Configured the Android production rewarded unit `ca-app-pub-9577898832448553/2638278065` in ignored `config/ads.prod.json`; the Android manifest app ID is `ca-app-pub-9577898832448553~3100157549`.
- Debug builds continue to use Google's rewarded-ad test unit; production unit IDs are injected only through the local release config.
- Bumped package version to `0.41.3+46`.
- Added mandatory append-only, versioned change-log rules for future agents.
- `flutter analyze`, 72 Flutter tests, and a release APK build with the local production-ad config passed; physical-device ad lifecycle/reward verification remains pending.
- Full release record: `docs/releases/V0413_ADMOB_CONFIGURATION.md`.

## v0.41.2+45 current change log
- Replaced direct `in_app_purchase` / `MARKET_VERIFY_URL` billing with
  RevenueCat `purchases_flutter`; no API key or products are configured.
- Added transaction-ID grant idempotency and a local card-capacity gate;
  purchases remain disabled until matching RevenueCat products are available.
- Added Dart solver/gameplay replay for all 334 chain levels / 361 groups,
  either-member hit testing, and blue/amber painter regressions.
- Added a physical-device integration test; both chain-member taps on level
  1001 passed on Samsung SM A546E (Android 16 / API 36).
- Prepared Firebase app/game/level, successful purchase, rewarded-ad and
  Crashlytics reporting hooks; telemetry consent is off by default and
  revocable. Locale and country properties are documented in the Firebase
  guide. No project credentials are configured.
- Migrated Material imports to `material_ui`, switched runtime localization
  delegates, and raised the minimum Dart SDK to 3.13. Full local tests/analyzer
  and Android debug build passed; Flutter 3.50 itself remains unverified here.
- Aligned all 103 Dart files under `lib`, `test`, and `integration_test` with
  the local Dart formatter; the read-only format gate now reports 0 changes.
- Automated verification results and non-device blockers are in
  `docs/development/CURRENT_STATUS.md`.

## Historical v0.14.0 status and next actions

The sections below this heading preserve the original handoff history; their
counts and pending items are not current.

## Historical v0.14.0 level design and solver invariants
1. No initial geometric arrow overlap; every arrow stays in board boundaries.
2. Each level must have at least one complete sequence without spending help cards, including mechanic prerequisites.
3. Key/lock and linked arrows must never form dependency cycles. For frozen arrows, thawing is always a legal action and must not cost lives.
4. Existing level IDs must remain stable; changing early-level mechanics is permitted only with a release note and regression tests. Saved `level`, `completed_levels`, help inventory, theme and locale keys must remain stable.
5. Solver state must include remaining arrow IDs, thawed IDs and future rotation/gate states. Memoize canonical state; enforce time/state budget. A timeout is not proof of impossibility.
6. Stone/board damage must be represented in the same collision geometry as gameplay; do not ship levels with unvalidated obstacle mechanics.
7. Difficulty is not just arrow count. Analyze legal first moves, dependency depth, branching, blocker links, diagonal share, mechanic count and measured human fail rate. Existing tier thresholds: score <16, <23, <32, <43, >=43; not calibrated.

## Historical mechanic rollout plan
| Levels | Intended content | State |
|---|---|---|
| 1-49 | Standard arrows and onboarding | shipped |
| 50-79 | Key/lock in spaced levels | metadata shipped |
| 80-149 | Key/lock + thawable ice | metadata shipped |
| 150-300 | Linked prerequisite introduced, mixed with ice/key | metadata shipped |
| 301-500 | Mixed dependencies, progressively denser | metadata shipped |
| 501-600 | 8x8 with key/lock | shipped |
| future | Fixed stone/hole board, rotating arrows, directional gates | **NOT shipped**; solver and animation design needed |

## Historical v0.14.0 mandatory next actions
1. On developer machine: `flutter pub get`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run`. Fix **all** syntax, static, widget and device defects before adding levels.
2. Test 49/50/80/150/300/500/501 and helper interactions: ice should thaw without losing lives; key unlocks; link dependency; repaint immediately; board position fixed; no stale icons.
3. Add solver regression tests covering cyclic dependencies, ice state transitions, forced removal, helper interactions, blocked stone, timeout semantics and deterministic solution replay. Current Python validator validates dependency order, but Dart solver is not yet device-tested.
4. Extract all hardcoded Turkish strings from `game_screen.dart`, `progress_screen.dart`, `settings_screen.dart` and achievement descriptions into a complete ARB localization catalog; supply translations in all 20 locales; run linguistic/RTL/CJK checks.
5. Implement a short tutorial overlay for first encounter of each mechanic; do not penalize experimentation with ice.
6. Prototype stone and damaged board with consistent point/segment collision, painter and solver. Only then generate or migrate additional levels. Rotators require dynamic direction state and explicit transition rules.
7. Run difficulty calibration using level completion rate, wrong taps, restart count and help-card use; no forced time limit. Balance level 120 complaint against new mechanic learning curve.
8. Integrate rewarded ads (only SDK callback grants +3), purchases, Play Games, privacy and store readiness after core gameplay is stable.

## Historical v0.14.0 release checklist
- [x] Existing 600 IDs preserved, new mechanics added to selected old levels.
- [x] Python geometric + dependency solvability checks executed.
- [x] 25 locale dictionaries and ARB files have matching 60-key inventories.
- [x] New handoff file and updated docs.
- [ ] Flutter analyzer and unit/widget tests executed.
- [ ] Real Android first-touch, theme, RTL and performance tested.
- [ ] Review the 25-language translations with native speakers; verify all screen text and RTL/CJK.
- [ ] Stone/rotator/board-damage mechanics completed and validated.
- [ ] Rewarded ad, purchases and store integration completed.

## Historical v0.14.0 known risks and constraints
- User previously found `MyApp` widget test mismatch and a `Scaffold` parenthesis error; always use actual `OkivaApp`, keep widgets small and test compilation.
- Board previously shifted when help card active; keep overlay in Stack, not inserted into Column.
- Old levels may feel easy; changing only density is insufficient.
- `CustomPainter` must repaint on every game-state change, including thaw, lock unlock, forced removal and card effects.
- Persisted progress remains but mechanic updates alter some previously played levels. Never delete user data.
- `PuzzleSolver` currently returns null on >24 arrows or state budget, which means **unknown**, not unsolvable. Add typed result enum before scaling to 3000 levels.

## How to hand off to the next AI agent
1. Read this file, latest git/ZIP changes, source and tests.
2. Identify last verified artifact and unverified assumptions.
3. Do not promise features without code + data + tests; do not claim compile success without Flutter.
4. Implement smallest safe increment; update this file with exact changes, validation results, open issues and next steps.
5. Package as `okiva_vX.Y.Z_fizosoft.zip`, include README, PROJECT_SPEC, AGENTS.md, validation report, all source and tests.

## v0.13.0 release note
- Added Bengali (`bn`), Urdu (`ur`), Marathi (`mr`), Telugu (`te`) and Tamil (`ta`); 25 selectable locales.
- Extracted 28 game, settings and achievement strings into locale keys. 60/60 keys now present in each locale dictionary and mirrored as `l10n/app_*.arb`.
- **Important:** Only Turkish and English versions of the newly extracted 28 strings have distinct translations. Other languages currently contain provisional English strings for these keys; this is not release-quality translation. Native translation and QA remain blocking.
- Runtime still uses `S` dictionaries; ARB files are staged for Flutter `gen_l10n` migration after developer-side Flutter analysis.
- 600 levels and game mechanics unchanged.

## v0.14.0 release note (supersedes v0.13 localization gap)
- Replaced the 28 English-provisional strings in 23 non-Turkish/non-English locales with target-language text. Existing Turkish and English strings retained.
- All 25 ARB files and runtime `S` dictionaries now have 60 keys and matching values for the 28 formerly incomplete strings.
- Validation: `python tool/check_locales.py` and `python tool/check_translation_quality.py` pass.
- Still blocked for production: native-speaker proofreading (especially inflection/plural forms), visual overflow/RTL/CJK tests, Flutter compile and tests, and final `gen_l10n` runtime migration.
- No changes to 600 levels, game logic, or saved progress keys.


## v0.15.0 gen_l10n migration (pending Flutter verification)
- Source-based Flutter gen_l10n configured for 25 locales, 60 keys and typed winBody placeholder.
- UI now uses AppLocalizations delegates and typed getters.
- Verify: flutter pub get, flutter gen-l10n, dart format lib test, flutter analyze, flutter test, flutter run.
- Do not mark as compiled until real Flutter tests pass. Level assets and saved progress are unchanged.

## v0.15.0 solver result contract
- `PuzzleSolver.analyze` returns `SolveResult` with `solved`, `impossible`, `limitReached`, or `unsupported`. Never treat `limitReached` or `unsupported` as proof that a level is unsolvable.
- Solver is offline validation only; currently declines levels with more than 24 arrows. `solve` remains for legacy callers and returns null for any non-solved status.
- Frozen arrows require two actions (thaw and remove). Expand regression tests before adding rotating arrows, rocks or damaged-board mechanics.
- Pending: execute Flutter/Dart tests, assess localization rendering on 25 locales, verify progress migration on device, and build a scalable solver for 25+ arrows.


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


## Documentation organization (v0.36)
Release-specific reports live under `docs/releases/`; engineering and development guides under `docs/development/`. Keep root `README.md` and `AGENTS.md` as entry points; update `docs/INDEX.md` for every new document.


## v0.37.0
Full project now contains 1,500 level JSON entries and a Market screen linked from Home. See `docs/releases/V037_FULL_PROJECT.md` and `docs/development/MARKET_INTEGRATION.md`. The 20 achievement reward milestones are sourced from `AchievementRewards`; no timed hint refill exists. Card purchase and rewarded-ad grants remain disabled pending SDK verification. Flutter build and device testing outstanding.

## v0.38.0
Market AdMob rewarded helper grants and Google Play consumable billing sources are in `lib/features/market/data/`. Read `docs/development/MARKET_BILLING_V038.md` before enabling production. Never grant purchases without backend verification. Flutter/native Play testing still required.

## v0.39.0 continuity
- LevelsScreen and AchievementsScreen are separate routes, backed by existing ProgressRepository and AchievementRewards.
- See docs/releases/V039_SEPARATE_PAGES.md and docs/development/SOURCE_CONTINUITY.md.
- Never mark Flutter build or tests passed without actually running them.
