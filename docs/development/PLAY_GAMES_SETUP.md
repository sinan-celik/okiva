# OKIVA Play Games test integration

> Current source uses optional Play Games integration. Local rewards extend
> through level 1500, while configured Play Games level IDs currently stop at
> 900. No real Console IDs/accounts have been verified; see
> [CURRENT_STATUS.md](CURRENT_STATUS.md).

## Status
- `games_services: 4.1.1` added, using `GameAuth`, `Achievements`, and a single `GooglePlayGamesGateway` adapter.
- Optional opt-in (`PLAY_GAMES_ENABLED=false` by default). No fabricated Play Games IDs; local achievements work offline.
- Ten proposed standard milestones: 1, 25, 50, 100, 150, 250, 400, 600, 750, 900 completed unique levels. Configure each as a **standard** achievement in Play Console.
- Local 750 and 900 milestone cards added; local progress remains authoritative.

## Console setup (required before real sign-in)
1. Create Play Games Services project for `com.fizosoft.okiva` in Google Play Console.
2. Set up Android credentials/OAuth client and correct SHA-1 for the signing certificate used in your test APK/AAB; enroll tester Google accounts.
3. Create and publish ten achievements in the Play Games Services project; copy each actual achievement ID.
4. After `flutter create --platforms=android --org com.fizosoft --project-name okiva .`, run `python tool/configure_play_games.py YOUR_NUMERIC_PROJECT_ID`.
5. Copy `config/play_games.example.json` to `config/play_games.local.json`, set `PLAY_GAMES_ENABLED` to `true`, paste real `PGS_ACH_*` IDs. Keep file out of Git.
6. Run `flutter pub get`, `flutter gen-l10n`, then `flutter run --debug --dart-define-from-file=config/play_games.local.json` on a registered tester device. The achievements screen has a sign-in button when enabled.
7. For both AdMob and Play Games configs, combine JSON keys into a single local file (e.g. `config/local.json`) and use one `--dart-define-from-file` flag. Never assume two files merge automatically.

## Important limitations
- No Console account, OAuth credentials or achievement IDs were available here; **live sign-in cannot be verified in this environment**.
- Current SDK pin is deliberately conservative; check compatibility with your installed Flutter/Android Gradle versions and upgrade after `flutter pub get`/`flutter analyze`.
- Unlock calls are idempotent in Play Games. Current bridge sends completed milestones on sign-in and subsequent completions; retries require connectivity.
- Google Play Games is optional; failure must never reset or block local saved progress.
- No cloud saves or leaderboards are enabled. Publish only after device tests, privacy review and account handling QA.

Sources: https://developer.android.com/games/pgs/console/setup and https://docs.flutter.dev/cookbook/games/achievements-leaderboard

## v0.26.0 mechanic achievements (optional)

Create three standard achievements in Play Console and map their exact IDs using
`PGS_ACH_BREAK`, `PGS_ACH_ROTATE`, and `PGS_ACH_COMBO` via `--dart-define` or a
local `--dart-define-from-file` configuration. Never invent IDs. Unlock thresholds
are 1 distinct stone-break level, 3 distinct rotation levels, and 2 completed
combined-mechanic levels. Local achievements work without Play Games sign-in.
