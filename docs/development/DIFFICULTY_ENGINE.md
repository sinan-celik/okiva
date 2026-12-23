# OKIVA difficulty engine v0.39

`assets/levels/difficulty_report.json` covers all 1,500 current levels. It is a
static diagnostic dataset, not a calibrated prediction of player difficulty.
Regenerate it with `python tool/analyze_difficulty.py`; that command does not
modify level assets.

## Per-level signals

- `arrows`: arrows on the board.
- `legalFirstMoves`: arrows immediately able to exit.
- `blockingLinks`: directed geometric blocker relationships.
- `dependencyDepth`: longest dependency walk, with cycles treated
  approximately.
- `cycles`: cycles detected during graph traversal.
- `diagonalShare`: fraction of diagonal arrows.
- `score`: provisional weighted geometric score.
- `breakActions` and `rotateActions`: estimated break taps and optional
  rotations, kept separate from the base score.

`DifficultyRepository` adds 1.5 points per break action and 2 points per
rotation before mapping the level to one of five tiers. Key/lock, ice, links,
stones and synchronized-chain interactions are not comprehensively represented
by this simple score. The thresholds and weights are uncalibrated.

The report generator and its mechanic-action regression test are
`tool/analyze_difficulty.py` and `tool/test_difficulty_report.py`. The level
solver is a separate validation gate; neither solver success nor arrow count
proves a puzzle's human difficulty.

## Next calibration step

Use privacy-aware completion rates, wrong taps, restarts and helper use; compare
those measurements with the static score; revise tier thresholds only after
human/device testing. Preserve stable level IDs and include relief levels.
