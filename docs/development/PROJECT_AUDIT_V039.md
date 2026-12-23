# OKIVA project audit and execution plan

> Historical audit for package v0.39.0+41. Current billing provider, chain
> coverage and verification status are maintained in
> [CURRENT_STATUS.md](CURRENT_STATUS.md) and
> [MARKET_BILLING_V040.md](MARKET_BILLING_V040.md).

**Audit date:** 23 December 2026  
**Current package version:** `0.39.0+41`  
**Scope:** current entry-point and agent Markdown, development/release docs,
Flutter source and tests, Python tooling, localization/level assets and Android
build setup.

## Current verification baseline

- Flutter 3.47.0 / Dart 3.13.0.
- `flutter gen-l10n`, `dart format lib test`,
  `dart format --output=none --set-exit-if-changed lib test`,
  `flutter analyze`, all 59 Flutter tests, and `flutter build apk --debug`
  passed. Analyzer, tests and build were rerun after adding explicit startup,
  ad and purchase failure logging.
- The Android scaffold is present; iOS is absent. No physical-device run was
  performed.
- Locale parity passed for 30 ARB files and 82 keys. The translation-quality
  script passed for its 25 non-beta locale subset.
- Static source/Markdown checks and all 12 discovered Python unit tests passed.
  The 500 new-level replay check and 11 chain-solver tests passed.
- The reference Python solver solved all 1,500 levels in 15 packs using
  24,034 states. `tool/verify_all_levels.py` now makes this check repeatable and
  is included in CI.
- Android build emitted a future-compatibility warning: `games_services` and
  `in_app_purchase_android` use Kotlin Gradle Plugin. Current debug build still
  succeeds.

## Issues found and addressed in this audit

1. **Stale current-state docs:** README, AGENTS, PROJECT_SPEC and CURRENT_STATUS
   described 0.10-0.38.1-era counts or claimed the SDK/Android scaffold was
   absent. Current entry points now reflect 0.39.0+41 and distinguish verified
   facts from external blockers.
2. **Stale reports/catalogs:** the level validation report covered only 600
   levels; achievement docs said 18 while the live catalog has 20; localization
   docs said 60 while ARB files have 82 keys. Reports and live docs are
   synchronized.
3. **Dart solver chain bug:** the solver removed one arrow from a synchronized
   pair although gameplay removes both atomically. Solver state/backtracking
   now removes/restores both; a regression test replays the returned action.
4. **Async economy serialization:** `EconomyStore.update` released its
   single-isolate lock before the preference write completed. The write is now
   awaited; the rewarded-card busy guard also remains active until grant
   persistence finishes.
5. **Test/CI baseline defects:** updated the stale 1,000-level assertion,
   stopped the animation test ticker, formatted the Dart tree, removed the
   deprecated localization option, and added full-corpus level solving plus a
   difficulty-mechanic regression test to CI.
6. **Windows validation:** Python tools now explicitly read/write UTF-8; the
   translation checker compares against the live ARB key inventory instead of
   a stale fixed count of 60.
7. **Difficulty report drift:** rerunning its generator previously dropped
   break/rotation effort fields. The report generator now preserves those
   mechanic counts, with a focused unit test.
8. **Commerce observability/contract:** startup and transaction failures were
   silently swallowed; initialization, ad and purchase verification failures
   now log explicit errors without logging purchase tokens. The purchase UI
   still treats `buyConsumable`'s launch result like a verified grant result;
   purchases are disabled and this callback lifecycle must be redesigned before
   enabling them.

## Remaining blockers and plan

| Priority | Work | Completion evidence |
|---|---|---|
| P0 before publishing | Initialize/attach the intended Git repository and remote; review staged files and protect private configs. This workspace currently has no `.git` metadata. | Clean status, reviewed ignore rules, first pushed branch/remote configured by the owner. |
| P0 before purchases | Separate purchase launch from verified grant UI state, then configure Play Console products and a trusted HTTPS token-verification service with idempotent delivery, refund and recovery handling. Purchases remain fail-closed until configured. | License-test purchases, duplicate/replay, pending/cancelled, invalid token and refund tests; UI reports success only after verified grant. |
| P1 device QA | Verify gameplay, levels around mechanic transitions, tap accuracy, persistence migration, ads, store and accessibility on physical Android devices. | Recorded device/OS matrix and test results. |
| P1 localization | Native-speaker review of all 30 locales, including RTL, pluralization, CJK and small-screen layouts. | Signed-off locale checklist and screenshots/device results. |
| P1 solver | Establish Dart solver parity against the Python reference corpus, including timeout/unsupported semantics and chain actions. | Repeatable Dart integration test; never equate budget exhaustion with impossible. |
| P1 privacy/ads | Add and verify consent/UMP and AdMob server-side reward verification before production ad claims. | Consent test cases and verified server callbacks. |
| P2 quality | Calibrate difficulty from privacy-aware completion/failure/help data and profile low-end frame timing. | Measured thresholds and device profile; no level-count increase before this gate. |
| P2 toolchain | Track Kotlin Gradle Plugin migration for the two Android plugins. | Compatible plugin releases and a clean build on the next supported Flutter toolchain. |

## GitHub publishing checklist

- Do not initialize Git or push without the owner's chosen repository/remote.
- Keep `.dart_tool/`, `build/`, signing files, `config/ads.prod.json`,
  `config/play_games.local.json` and `config/local.json` out of the public
  history; existing ignore rules cover these paths.
- Include source, tests, `pubspec.lock`, level assets, validation reports and
  current docs. Do not publish real service credentials or production IDs.
- On every future release, update README, AGENTS, PROJECT_SPEC,
  CURRENT_STATUS, the deterministic validation report and the release note.
  Keep older release notes as immutable historical snapshots.

## Immediate next steps

1. Owner reviews the current source/docs changes and chooses a GitHub remote.
2. Run the Android smoke-test checklist on the target phone.
3. Keep purchases disabled while the verification backend is absent.
4. Schedule native-language QA and Play/AdMob configuration only when the
   relevant owner accounts and test devices are available.
