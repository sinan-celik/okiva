# OKIVA difficulty plan (current v0.39; provisional)

## Existing board-size progression

| Level range | Board |
|---|---|
| 1-100 | 6x6 |
| 101-400 | 7x7 |
| 401-700 | 8x8 |
| 701-800 | 9x9 |
| 801-900 | 10x10 |
| 901-1250 | 11x11 |
| 1251-1500 | 12x12 |

The long-term target remains 3,000 levels, but the structure and density for
1501-3000 are not yet approved. Do not generate them before defining distinct
content goals and validating mechanics, accessibility and solving cost.

## Calibration requirements

The current five tiers use a static geometric report and provisional per-action
costs for breaks and rotations. These are sorting signals, not a calibrated
player-difficulty score. Arrow count alone is not a difficulty measure.

Before expanding content, collect privacy-aware completion rate, wrong taps,
restarts and helper-card use; playtest transitions and relief levels; verify
every generated level with the reference solver; and separately add Dart solver
parity tests. All layouts must remain readable without zoom.
