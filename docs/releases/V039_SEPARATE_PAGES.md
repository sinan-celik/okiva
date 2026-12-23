# OKIVA v0.39.0 - Separate pages

- Home navigation now opens independent LevelsScreen and AchievementsScreen routes.
- Removed two-tab ProgressScreen presentation. Existing progress repository, level selection and achievement claiming logic remain shared and unchanged.
- Reward cards now have game-themed trophy/verified icons, gradients and status outlines.
- 1,500 level assets and 30 localization files preserved without new untranslated keys.
- At the original v0.39 package snapshot, Flutter analysis, tests and device
  build had not yet been run. The follow-up verification in
  [PROJECT_AUDIT_V039.md](../development/PROJECT_AUDIT_V039.md) records the
  current automated results; physical-device verification is still pending.
- Billing server verification and Android/iOS platform scaffolding remain separate release blockers.
