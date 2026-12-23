# Mechanic achievements: historical rollout notes

> The current local reward catalog has 20 milestones. This v0.26 rollout note
> records three mechanic achievement rules; use
> [ACHIEVEMENT_REWARDS.md](ACHIEVEMENT_REWARDS.md) for the current reward
> catalog and [CURRENT_STATUS.md](CURRENT_STATUS.md) for verification status.

- Stone Breaker: break a stone in **1 distinct level**.
- Arrow Turner: rotate an arrow in **3 distinct levels**.
- Combo Master: **complete 2 distinct levels** after both breaking a stone and rotating an arrow in that run.
- Events are saved as distinct level IDs in `mechanic_broken_levels`, `mechanic_rotated_levels`, and `mechanic_combo_levels`. Replays do not inflate counts; debug admin does not record them. Existing progress keys are preserved.
- Optional Play Games environment IDs: `PGS_ACH_BREAK`, `PGS_ACH_ROTATE`, `PGS_ACH_COMBO`. Without configured IDs, achievements remain local. No real Play Console achievements have been created.
- Early mechanic introduction: breakable 20, rotation 32, first forced combined 48; additional levels spaced through 520. Original arrow geometry remains identical.
- Native speaker QA, Flutter/Dart tests, real-device gameplay and complete solver runs are pending.
