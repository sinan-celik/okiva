# OKIVA | Fizosoft - living project specification

**Current version:** `0.41.9+52`
**Package:** `okiva`  
**Android ID:** `com.fizosoft.okiva`  
**Current status and verification:** [CURRENT_STATUS.md](CURRENT_STATUS.md)

## Current product decisions and scope

- Android-first 2D Flutter/Dart arrow puzzle; eight directions; arrows are 2-8
  cells long. Board sizes currently range from 6x6 to 12x12.
- Long-term target is 3,000 levels; **1,500 are currently shipped**. Do not
  increase the level count until generated content, solver, UI and data checks
  are complete.
- No timer. First 20 levels have unlimited lives; later levels start with 7.
  At zero lives, restart is always available; a rewarded ad may grant +3 only
  after a verified SDK reward callback.
- Help cards are activated and then targeted directly on the board. Card
  activation does not shift the board. Inventory persists locally.
- Active mechanics include key/lock, thawable ice, fixed/breakable stones,
  rotating arrows and synchronized two-arrow groups.
- Every synchronized chain group contains exactly two distinct arrows; an
  arrow belongs to at most one group. Both members display `⛓` and move or are
  removed together. Legacy `linkedArrows` data is not shipped.
- Levels, settings, achievements and Market pages are separate routes. Progress
  and the EconomyStore remain local SharedPreferences data.
- 30 selectable locales use 84 ARB keys. Key parity is checked; linguistic,
  RTL, CJK and small-screen review remain release work.
- Material widgets use the standalone `material_ui` package. Minimum Dart SDK
  is 3.13. Runtime Material localization delegates also use the new package;
  generated l10n legacy delegate deprecation is scoped to the generated file.
- There are 20 local achievement reward milestones. Market consumable purchases
  use RevenueCat's Flutter SDK and remain fail-closed until a public Android SDK
  key and matching store products are configured. Local transaction-ID claims
  are not a secure multi-device ledger or refund reconciliation system. The
  current SDK configuration omits a custom App User ID, so RevenueCat uses an
  anonymous ID; an OKIVA membership is not required, but local consumable
  balances are not recoverable across reinstall/devices.
- Firebase Analytics and Crashlytics currently default off and share a
  revocable Settings control. The selected target is default-on only after the
  public privacy policy, Play Data safety disclosures and applicable regional
  requirements are verified. Until then, keep collection default-off. The
  `country` property is derived only from the device locale region, not GPS; do
  not send direct identifiers, receipts or transaction IDs.
- New installs receive 3 of each helper card as a universal starter balance;
  never condition this or any other reward on telemetry acceptance.
- Android AdMob app, rewarded, and interstitial IDs are configured. Debug
  builds always use Google's official test units; production unit config is
  local and ignored by Git. Interstitials start after 100 unique completed
  levels, occur every five unique completions at most, only between successful
  levels, and share a five-minute cooldown with rewarded ads. No ad-free
  entitlement is configured; helper-card purchases do not exempt users.
  Physical-device ad lifecycle verification is pending.
- Preserve progress and economy keys. Never grant fake ad or purchase rewards,
  and never describe local balances as server-secure or cross-device.

## Current verification

- For v0.41.4+47, `flutter analyze`, all 75 Flutter tests,
  `python tool/static_quality.py`, and a release APK build using the local
  rewarded/interstitial IDs passed. Physical-device ad testing remains
  pending.
- Flutter 3.47.0 / Dart 3.13.0: localization generation, format check across
  103 Dart files, analyzer, all 72 tests and Android debug APK build passed
  after the Material UI migration. Flutter 3.50 itself was not available for
  validation in this workspace.
- Independent Python and Dart solvers now solve/replay all 1,500 packaged
  levels. This is not a physical-device gameplay/readability test.
- The v0.41.8 device smoke test covered level 1001 and both chain-member tap
  targets. Phone readability and physical touch QA remain pending.
- v0.41.9+52 converted 388 legacy-linked levels: 304 preserved their arrow
  placement and 84 repositioned chain arrows. All 1,500 levels now pass both
  Python and Dart solver replay; 722 levels contain 849 valid chain groups.
  Exact changed IDs/groups are recorded in
  [chain_conversion_report.json](../../assets/levels/chain_conversion_report.json).
- Firebase event hooks, Crashlytics error handlers, and the consent setting
  have automated tests. The `okiva-game` Android Firebase app is configured,
  but live events and native crash uploads have not been verified.
- Android scaffold exists; iOS scaffold is absent. Physical-device, store,
  native-speaker and performance checks remain pending.
- v0.41.8+51 fixes a release-only WorkManager startup crash by keeping
  reflectively instantiated Room database constructors through R8. The
  production-config release APK launched on Samsung SM A546E (Android 16 /
  API 36) with WorkManager initialized and `MainActivity` resumed. The APK is
  debug-signed and is not publishable.

## Current release gates

1. Use the verification commands and exact open items in
   [CURRENT_STATUS.md](CURRENT_STATUS.md).
2. **First integration priority:** configure RevenueCat's Android public SDK
   key and exact consumable products;
   test with RevenueCat Test Store and then Google Play closed testing. Keep
   purchases unavailable until a matching product is returned. Add a
   webhook-backed ledger before claiming cross-device recovery or refund
   reconciliation.
3. Set up and verify Play Games Console credentials/achievement IDs and
   Firebase Cloud Messaging notifications. Messaging needs a separate design
   for permission/opt-in, localized content, foreground/background behavior,
   token handling and privacy; it is not currently implemented.
4. After integrations, complete store/release preparation: signing and AAB,
   internal/closed-track validation, privacy/Data safety disclosures, localized
   store materials, consent, Crashlytics symbols and physical-device QA.
5. Before publishing, review tracked/staged files and ignore rules. The `origin`
   remote is configured; never publish private local configuration or service
   credentials. This applies to both GitHub and Play publication.
6. Current Firebase collection remains disabled until the public privacy
   policy, Play Data safety disclosures, applicable regional requirements and
   Android Crashlytics symbol-upload setup are complete. The selected target
   after review is default-on with an easy opt-out; provide explicit consent
   where required. Do not claim release readiness before device,
   localization, privacy and production-store validation.
7. Difficulty/content tuning is a proposal, not a commitment: adjust existing
   level ease/hardness and consider chain/ice/stone combinations only after
   solver, replay, difficulty and gameplay checks. Preserve level IDs and saved
   progress; do not increase the shipped level count as part of unverified
   tuning.

## Analytics, debug and build policy

- The user selected default-on Analytics/Crashlytics after disclosures are
  ready. A non-publishable draft exists at
  `docs/privacy/PRIVACY_POLICY_DRAFT.md`, but publisher/contact details and the
  public URL are missing, and applicable rules for Türkiye and EU/EEA
  distribution have not been reviewed. Keep collection default-off until these
  blockers are resolved. Once enabled, provide a clear notice and an
  easy-to-find setting to disable collection.
  Never obstruct dismissal/opt-out or tie a game reward to telemetry consent.
- Always-on collection broadens usage-event and Firebase diagnostic/device
  metadata collection. This does not require an Android runtime permission, but
  does not remove the Play Data safety/privacy-policy obligations or any
  jurisdiction-specific consent requirement. If analytics and crash-reporting
  policies differ, expose separate controls rather than bundling consent.
- `OKIVA_FIREBASE_ENABLED` is a build-time Firebase configuration gate;
  `OKIVA_ADMIN` is a separate internal QA mode, additionally guarded by
  `kDebugMode`. Admin mode unlocks levels for testing and must never be
  available in release builds. Firebase DebugView is a diagnostic workflow,
  not a player-facing mode.
- Do not run a production release build for every edit. Use formatter/analyzer
  and focused tests for Dart changes, corpus/solver gates for level data, and
  a debug build/device test when native integration requires it. Build release
  APK/AAB for a release candidate or when validating release-only packaging,
  signing, obfuscation or configuration.

## Release records and versioning

- For every meaningful code, configuration, or release-status change, create a
  dated, versioned release note and append to the current changelogs. Never
  overwrite, delete, or silently rewrite earlier release records.
- Increment package version and build number in `pubspec.yaml`; synchronize
  `README.md`, this specification, `CURRENT_STATUS.md`, and `AGENTS.md`, then
  add the release note to `docs/INDEX.md`.
- Record exact validation commands and outcomes, plus remaining blockers.
  Keep local ignored configuration out of Git and document how another
  checkout can configure it.
- The agent handoff in [AGENTS.md](../../AGENTS.md) is the operational source
  for this rule.

## v0.41.0 update

- Added consent-gated Firebase Analytics and Crashlytics hooks for app/game
  starts, level starts, successful RevenueCat consumable grants, rewarded-ad
  impressions/rewards, and Flutter/platform fatal errors.
- Added `app_language` and `country` user properties; `country` is a device
  locale region code, not location data. Collection is off by default and can
  be revoked in Settings; the `okiva-game` project is configured and live
  device verification remains pending.
- Added 2 consent strings across all 30 ARBs (84 message keys). Translation
  parity is tested; native proofreading remains pending.
- See [Firebase Analytics and Crashlytics setup](FIREBASE_ANALYTICS_V041.md).

## v0.41.1 update

- Migrated app/test Material imports to standalone `material_ui` and the
  runtime localization delegate list to its Material delegates.
- Raised minimum Dart SDK to 3.13 to satisfy `material_ui` 1.14.0.
- `flutter gen-l10n` still emits a deprecated legacy delegate property; a
  generated-file-only suppression is configured in `l10n.yaml`. Remove it when
  Flutter's generator emits standalone delegates.
- See [Material UI migration note](../releases/V0411_MATERIAL_UI_MIGRATION.md).

## v0.41.2 update

- Formatted all Dart source, tests, and integration tests using the project's
  formatter; the non-writing `dart format` gate now passes with no changes.
- No gameplay, localization data, persistence, or level assets changed.

## v0.41.3 update

- Configured the Android AdMob production rewarded unit ID in ignored local
  `config/ads.prod.json`; debug continues to use Google's test unit.
- Bumped the package to `0.41.3+46`. Append-only versioned change logging is
  now mandatory; see [AGENTS.md](../../AGENTS.md).
- Analyzer, all 72 Flutter tests, and production-config release APK build
  passed. Physical-device ad verification remains pending.

## v0.41.4 update

- Added Android interstitial ads with a 100-completion start threshold,
  every-five-completions cadence, between-level placement, and a shared
  five-minute full-screen cooldown.
- Added the interstitial unit in ignored local `config/ads.prod.json`; debug
  uses Google's official test unit. Interstitial impressions are consent-gated
  in Analytics.
- No ad-free entitlement is currently configured; card purchases do not
  exempt users.
- Updated package version to `0.41.4+47`; older changelog entries are
  preserved. See [the release record](../releases/V0414_INTERSTITIAL_ADS.md).

## v0.41.5+48 roadmap checkpoint — 24 December 2026

- Prioritized RevenueCat project/product configuration and test-track
  verification; documented Play Games and Firebase Messaging as subsequent
  integrations, with store/release preparation after integration QA.
- Recorded possible difficulty rebalancing and chain/ice/stone level changes
  as uncommitted content work; no level assets or gameplay changed.
- Documented default-off telemetry, internal-only admin/debug behavior, and
  scoped build/test policy. This is a documentation/planning checkpoint; no
  Flutter build or tests were run.

## v0.41.6+49 telemetry policy decision — 24 December 2026

- Recorded the user-selected target to enable Analytics/Crashlytics by default
  after disclosures are complete. Current collection remains off pending a
  public privacy-policy URL and review for Türkiye + EU/EEA.
- Documented easy opt-out and the prohibition on obstructive consent prompts
  or rewards conditioned on telemetry acceptance.
- Confirmed RevenueCat's anonymous App User ID requires no OKIVA membership;
  existing fresh installs already receive 3 cards of each type universally.
- `git diff --check` and `python tool/static_quality.py` passed. Documentation
  only; no Flutter build or tests were run.
- See [the full telemetry policy record](../releases/V0416_TELEMETRY_POLICY.md).

## v0.41.7+50 privacy-policy draft — 24 December 2026

- Added an unpublished privacy-policy draft based on current app integrations.
  It marks unknown publisher/contact, retention, SDK and regional details as
  unresolved rather than inventing them.
- Telemetry behavior remains unchanged and default-off until the policy,
  Play Data safety declarations and applicable regional requirements are
  complete.
- `git diff --check` and `python tool/static_quality.py` passed. Documentation
  only; no Flutter build or tests were run.
- See [the draft](../privacy/PRIVACY_POLICY_DRAFT.md).

## v0.41.8+51 Android release startup fix — 25 December 2026

- Added an R8 keep rule for Room-generated database constructors after
  reproducing a release-only WorkManager startup crash; the debug build worked
  on the same device and stored app data.
- Reduced Gradle JVM heap/metaspace limits from 8 GB/4 GB to 4 GB/2 GB after
  the initial release build failed to allocate native memory on this 7 GB host.
- Diagnostic v0.41.7+50 `flutter build apk --debug` passed and launched on
  the same device with existing app data. The v0.41.8 production-config release
  build passed using a temporary JDK 17 selection; Flutter's previous JDK
  setting was restored.
- The release APK installed and launched on Samsung SM A546E (Android 16 /
  API 36); Firebase and WorkManager initialization succeeded, and
  `MainActivity` remained resumed. User app data was preserved.
- `git diff --check` and `python tool/static_quality.py` passed. Dart analyzer
  and tests were not run because no Dart behavior changed. Production signing
  and broader release QA remain pending.
- See [the detailed release record](../releases/V0418_ANDROID_STARTUP_FIX.md).

## v0.41.9+52 synchronized chain migration — 25 December 2026

- Replaced all non-empty legacy `linkedArrows` with disjoint two-arrow groups.
  The 304 levels that solved without layout changes retain their original
  arrow geometry; the 84 regenerated layouts are listed in the conversion
  report.
- Both chain members now render `⛓`; connector rendering remains in place.
  Forced removal, Eraser and Path Clearer remove/animate both members. Each
  removed arrow is recorded once in successful-move progress; each card is
  consumed once.
- Python and Dart solver replay pass for all 1,500 levels. `flutter analyze`,
  all 80 Flutter tests, all 13 Python tests, static quality, difficulty report
  refresh, and the 104-file Dart format check passed.
- Physical-device readability/gameplay QA for the repositioned layouts is
  still pending. See [the release record](../releases/V0419_SYNCHRONIZED_CHAINS.md).

## v0.40.0 update

- RevenueCat Flutter SDK replaces direct store billing for consumable helper
  packs. Purchases require configured public SDK key and matching products.
- Transaction-ID grants are idempotent in the local EconomyStore; no
  cross-device ledger, reinstall recovery, or refund webhook is implemented.
- Dart solver/gameplay replay covers all 334 chain-enabled levels / 361 groups;
  chain connector drawing and both-member hit testing have focused tests.
- Current detailed setup and verification: [MARKET_BILLING_V040.md](MARKET_BILLING_V040.md)
  and [CURRENT_STATUS.md](CURRENT_STATUS.md).

## Historical project record

The versioned sections below preserve project history and are not current
feature flags or outstanding-task lists.

## v0.6.0 completed

- [x] Reconstructed feature-first project with smaller widgets and clearer modules.
- [x] Corrected `home_screen.dart` structure using separate build helpers.
- [x] 400 generated prototype levels in 4 asset packs, 6x6 and 7x7.
- [x] Python geometric validator and exact solver; pack integrity report.
- [x] Help card inventory persisted with SharedPreferences.
- [x] Hint highlight, erase any arrow, clear one blocker.
- [x] Functional help card selection sheet and remaining-use counters.
- [x] Unit tests for game rules, help inventory, hit testing and safe ad boundary.
- [x] Widget test uses `OkivaApp`, not `MyApp`.
- [x] Installation and migration instructions.

## Open issues and next milestones

- [ ] Compile and run v0.6.0 with `flutter analyze`, `flutter test`, `flutter run` on Sinan's PC.
- [ ] Improve help target selection: tap the arrow directly instead of numeric ID sheet.
- [ ] Ensure inventory consumption is transactional if storage writes fail or game is closed.
- [ ] Refine responsive layout on small screens and accessibility settings.
- [ ] Add difficulty metrics, 8x8+ boards, and 3,000 production-quality levels.
- [ ] Validate layout equivalence under rotation/reflection.
- [ ] Add real AdMob rewarded flow, consent, RevenueCat purchases and store.
- [ ] Implement daily challenge, notifications, achievements, Play Games and localization.
- [ ] Profile frame times, RAM and audio resources on low-end devices.

## Migration caveat

The original v0.5.0 ZIP was not accessible in this authoring environment. The v0.6.0 package is reconstructed from the agreed architecture and includes newly generated levels 1-400. Earlier level layouts may differ. Back up existing installations and do not overwrite production progress without a migration test.

## Change log

- v0.1.0: First prototype.
- v0.2.0: Geometry and animations.
- v0.3.0: Audio and celebrations.
- v0.4.0: 100 levels and 7-heart system.
- v0.5.0: Feature-first architecture, playful UI and improved touch response.
- v0.6.0: 400 levels, 7x7 board, three help cards, modular home fix and tests.

## v0.7.0 update

- [x] Active help-card targeting on board: Silgi and Yol Aç, with cancelable selection mode.
- [x] Removed numeric-ID target selection sheet.
- [x] Fixed in-place `PuzzleGame` state repaint via `BoardPainter` revision token.
- [x] Added level grid and seven local achievement milestones.
- [x] Added completed-level and achievement-counter persistence, migration from existing `level` key.
- [x] Added progress repository and stale-repaint regression tests.
- [ ] Run Flutter compiler, analyzer and widget tests on the target development PC.
- [ ] Quantify difficulty for levels 100-200; do not increase density blindly.

**Current version:** 0.7.0+7. **Level count:** 400, unchanged from v0.6.0.

## v0.8.0 update
- [x] One-time +3 Silgi and +3 Yol Aç returning-player grant; no full inventory reset.
- [x] Active-card banner moved into overlay to prevent board displacement.
- [x] Ayarlar: music, effects, reduced motion with local persistence.
- [x] Levels 401-500, 8x8, 12-15 arrows; existing 1-400 unchanged.
- [x] Candidate difficulty score uses initial available moves and blocking links.
- [x] Added 500-level achievement and inventory migration tests.
- [ ] Flutter compilation and device verification.
- [ ] Human-calibrated difficulty and larger 8x8-12x12 boards.

**Current version:** 0.8.0+8. **Total:** 500 levels.

## v0.9.0 update
- [x] Difficulty graph metrics for all 500 unchanged levels; detailed report and group means.
- [x] System/light/dark mode with persisted selection.
- [x] First-stage Turkish, English and German UI strings, persisted locale selection.
- [x] Central theme/language preferences and semantic surface colors.
- [x] Preference and translation-key tests.
- [ ] Finish translating all dialogs, achievements and notifications; migrate to ARB/gen_l10n for 10-language release.
- [ ] Smooth the sharp measured difficulty increase between 301-400 and 401-500.
- [ ] Flutter analyzer, widget tests, Android layout and accessibility verification.

**Current version:** 0.9.0+9. **Levels:** 500 unchanged from v0.8.0.

## v0.10.0 update
- [x] Fifteen selectable locales: tr, en, de, fr, es, pt, it, nl, pl, ru, ar, ja, ko, zh, hi.
- [x] Complete 26-key main UI dictionary across all 15 locales; persisted selection and RTL for Arabic.
- [x] Level-list difficulty dots from measured static blocking graph score, loaded on demand.
- [x] Localization key completeness and difficulty-band unit tests.
- [ ] Finish translating every legacy dialog, achievement description and secondary message.
- [ ] Migrate dictionaries to ARB/gen_l10n, add pluralization and native-speaker proofreading.
- [ ] Flutter analyzer/test and Android RTL, CJK font and narrow-screen verification.

**Current version:** 0.10.0+10. **Levels:** 500 unchanged.

## v0.11.0 kararları
- 600 bölüm, ilk 500 değişmez. Yeni 100 bölümde 8x8, 15-17 ok ve anahtar/kilit ilişkisi.
- Zorluk puanına göre 5 kademe: <16, <23, <32, <43, >=43; kalibrasyon gereklidir.
- Bölüm ekranında kademe filtresi, sanal/lazy grid; ilerleme anahtarları değişmez.
- 20 dil seçeneği (15 mevcut + th, vi, id, ms, zh_Hant), yeni diller kısmi çeviri.
- Sonraki aşama: anahtar/kilit öğretici ekranı, kilit animasyonu, donmuş ok (iki aşamalı), zincir bağımlılığı ve seviye çözücüsünde mekanik doğrulama; ARB/gen_l10n.

## v0.12.0 scope
- No increase above 600 levels.
- Key/lock begins around level 50, ice around level 80, linked prerequisites around level 150. Existing geometry unchanged; mechanics added to 249 levels from 50-500.
- 20 language dictionaries now contain matching 32 UI keys; remaining hardcoded texts require ARB migration and native QA.
- Bounded DFS puzzle solver added for key/lock, ice, linked prerequisites and currently modeled stone checks. Stone/rotating/board damage not shipped in level assets.
- `AGENTS.md` is the authoritative AI-agent handoff file; update it with each release.

## v0.13.0 localization
- Five added locales: bn, ur, mr, te, ta; total 25.
- 28 more UI keys, total 60 per locale. Source dictionaries plus staged ARB files.
- Native translations of the newly extracted strings and `gen_l10n` runtime migration are pending.

## v0.14.0 translation completion
- 25 locales x 60 UI keys, no English-provisional values among the 28 keys introduced in v0.13.
- S dictionary and ARB values synchronized and checked by offline scripts.
- Next: native linguistic QA, RTL and small-screen text overflow, gen_l10n migration after Flutter SDK tests.


## v0.15.0 gen_l10n migration (pending Flutter verification)
- Source-based Flutter gen_l10n configured for 25 locales, 60 keys and typed winBody placeholder.
- UI now uses AppLocalizations delegates and typed getters.
- Verify: flutter pub get, flutter gen-l10n, dart format lib test, flutter analyze, flutter test, flutter run.
- Do not mark as compiled until real Flutter tests pass. Level assets and saved progress are unchanged.

### v0.15.0 solver requirements
A search-budget timeout must not be presented as an unsolvable puzzle. Current solver statuses: solved, impossible, limitReached, unsupported. Larger boards require a future scalable implementation. No level geometries or progression IDs changed in this release.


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

## v0.37.0 integration
- Level count: 1500 (packs 001-015); new levels 1001-1500 contain 361 synchronized chain pairs.
- Market entry on Home: live helper inventory and milestone targets/rewards. Card rewarded ads and purchases remain disabled until verified grant callbacks are implemented.
- No automatic timed helper refill is configured; the Market explains earning paths.
- Localizations: 30 ARB files, 81 keys each. Generated Flutter localization requires `flutter gen-l10n`.
- Verification: `python tool/verify_500.py`, `python -m unittest tool/test_chain_solver.py`, `python tool/check_locales.py`.
- Flutter analysis, tests and device integration remain unverified in this environment.
