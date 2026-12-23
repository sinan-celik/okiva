# OKIVA code review / SDLC checklist

> Historical findings below are from v0.18.0. For verified v0.39 status and
> current blockers, see [CURRENT_STATUS.md](CURRENT_STATUS.md) and
> [PROJECT_AUDIT_V039.md](PROJECT_AUDIT_V039.md).

## Architecture (KISS, YAGNI, SOLID)
- Keep `features/game/domain/puzzle.dart` pure and independent of UI/platform SDKs; `PuzzleSolver` is offline only.
- Keep platform integrations behind gateways: `RewardedAds`, `PurchaseGateway`, `PlayGamesGateway`; optional features default off. Avoid adding Riverpod/Bloc/Flame merely for fashion (YAGNI).
- Keep `GameConfig.levelCount` as one source of truth. Data files are grouped into 100-level packs and cached; do not preload all levels into widgets.
- `RepaintBoundary` already surrounds the board. Do not introduce a game loop without profiling; Flutter CustomPainter is suitable for a turn-based game.
- Domain layer still mixes mutable game state and collision geometry in `puzzle.dart`. Next refactor: separate `CollisionGeometry`, immutable `PuzzleLevel` validation, and `PuzzleGame` state behind unit tests. Do not rewrite all at once.

## Identified risks / technical debt
1. No Flutter SDK in authoring environment: **Dart analyzer, widget tests, native Android tests and actual Play Games sign-in have not run**. Do not call this release production-ready.
2. Historical test references and locale generation need `flutter gen-l10n` before analyze.
3. 225 previously numbered levels gained a thaw step; 20 layouts were swapped in 401-500. Old completion records remain, but a replayed level may differ from what the user completed. Do not reset progress.
4. Current `difficulty_report.json` uses provisional scoring. User-facing five-tier labels should eventually use calibrated critical-depth and branching metrics, not just arrow count.
5. Play Games bridge is opt-in and requires real Play Console IDs and registered test accounts; no fake authentication.
6. Rewarded ads need consent/UMP, lifecycle and idempotent reward QA; RevenueCat checkout and transaction reconciliation are pending.
7. Keep secrets off-device. Build-time `--dart-define` values are visible in the app binary.

## SDLC release gates
- Static checks: `dart format --output=none --set-exit-if-changed lib test`, `flutter analyze`, `flutter test`.
- Data gates: every level valid, no duplicate IDs, 900/900 solved, depth trend report and gameplay regression for 120, 400, 401, 420, 500.
- Integration: debug Play Games sign-in with SHA-1 and registered tester, achievements sync, offline fallback; AdMob test ad and no false rewards.
- Device: input latency, stable board position, frame timing, RTL layout, persistence migration, no admin access in release.
- Release: changelog, reviewed permissions/privacy, consent, Play internal testing, production signing and IDs.
