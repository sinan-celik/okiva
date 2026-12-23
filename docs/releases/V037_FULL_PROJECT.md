# OKIVA v0.37.0 complete source bundle

- Integrated five new packs, IDs 1001-1500, into the Flutter asset folder. `GameConfig.levelCount=1500`; the existing `LevelRepository` uses dynamic 100-level pack loading and therefore discovers packs 011-015 automatically.
- Added 500 difficulty rows to the existing difficulty report (provisional ratings; needs player calibration).
- Added Market entry on Home; cards read authoritative `HelpInventory`, milestone rewards read `AchievementRewards`.
- Added milestone rewards at 1250 (+3 hints) and 1500 (+3 path clearers); previous 18 milestone rewards unchanged.
- Market strings translated in all 30 ARB locales; localization key parity checked, native-speaker QA still needed.
- Rewarded-ad and purchase actions for card acquisition intentionally disabled until SDK callbacks can securely grant cards; existing rewarded-ad +3 lives flow remains unchanged. No fabricated prices or timed hint refill.
- Imported independent Python chain solver and 500-level replay verifier.
- Existing first 1000 level packs and progress keys remain unchanged.

## Verification gates

- Offline geometry/replay: 500/500 new level solutions passed.
- `flutter gen-l10n`, `flutter analyze`, `flutter test`, device UI and SDK verification not run in the build environment (Flutter SDK unavailable).
- Market purchase and ad-to-card grant are not production enabled.
