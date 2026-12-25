# Synchronized chain conversion v0.41.9+52

**Date:** 25 December 2026

## Changes

- Converted the 388 levels with non-empty `mechanics.linkedArrows` into
  synchronized two-arrow `chainGroups`. The original relation graphs had 688
  edges; 200 levels reused arrow IDs across edges, so each level uses a
  maximum disjoint matching rather than placing an arrow in multiple groups.
- 304 levels solved with their original arrow geometry. In 84 levels, only
  chain-member positions were adjusted; level IDs, piece IDs, dimensions,
  arrow directions/lengths, and non-chain mechanics were preserved. Exact
  converted/repositioned IDs and selected pairs are in
  [chain_conversion_report.json](../../assets/levels/chain_conversion_report.json).
- `linkedArrows` is absent from all shipped levels. The corpus now has 722
  chain-enabled levels and 849 valid groups; each group contains two distinct
  arrows and no arrow is reused in another group.
- Both group members render `⛓`; the animated connector remains. The eraser
  and Path Clearer animate and force-remove the full group, consume one card,
  decrement the remaining-arrow counter by two, and record progress for both
  removed arrows.
- Added full-corpus Python/Dart data and solver gates, plus focused rendering,
  force-removal, card-consumption, and progress regressions.

## Validation

- `python tool/convert_linked_arrows_to_chains.py` — converted 304 levels and
  repositioned 84.
- `python tool/verify_all_levels.py --write-report` — **1,500/1,500 solved**,
  23,546 states; no timeout counted as success.
- `python -m unittest discover -s tool -p "test_*.py"` — **13 tests passed**.
- `flutter analyze` — **no issues found**.
- `flutter test` — **80 tests passed**, including Dart solver replay and
  structural checks over every packaged level.
- `dart format --output=none --set-exit-if-changed lib test integration_test`
  — **104 files, 0 changes**.
- `python tool/analyze_difficulty.py`, `python tool/static_quality.py`, and
  `git diff --check` — passed.
- Compared parsed level records with `HEAD`: only the 388 intended levels
  changed semantically; all other levels and all non-chain mechanics stayed
  unchanged.

## Remaining validation

Physical-device readability and gameplay QA for the 84 repositioned layouts
remain pending. No system/network settings were changed, no release build was
needed, and nothing was pushed.
