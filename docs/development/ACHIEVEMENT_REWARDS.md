# Achievement reward milestones v0.39

The live catalog contains 20 one-time local rewards. Exact card type and
quantity are defined only in
`lib/features/helpers/domain/achievement_rewards.dart`; do not duplicate reward
amounts in the UI or another catalog.

| Category | Progress thresholds | Milestones |
|---|---|---:|
| Completed levels | 10, 25, 100, 250, 500, 1000, 1250, 1500 | 8 |
| Distinct levels with a stone break | 1, 3, 10, 25 | 4 |
| Distinct levels with an arrow rotation | 1, 3, 10, 25 | 4 |
| Distinct levels completed with both mechanics | 1, 2, 5, 10 | 4 |

Claims are one-time and recorded with the local `EconomyStore`. Admin preview
cannot claim rewards. The local SharedPreferences ledger is not a secure,
server-authoritative or cross-device economy.

The Market and Achievements pages must read the live catalog. There is no timed
helper-card refill.
