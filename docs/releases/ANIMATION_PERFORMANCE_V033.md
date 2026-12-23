# OKIVA v0.33 Animation rendering optimization

## Before
Both animation controllers called `setState()` on every tick. This rebuilt the full GameScreen subtree, including title, counters, help buttons and board.

## After
`BoardPainter` and `CelebrationPainter` listen directly to their `Animation<double>` via `CustomPainter(repaint: animation)`. `RepaintBoundary` isolates the board and celebration layers. Celebration painter remains mounted and draws nothing at 0/1; no per-frame widget insertion/removal. Structural changes still use setState. Movement/wobble timings are preserved.

## Tests and performance acceptance
Added widget test to assert animation ticks do not rebuild the parent. Run `flutter test test/animation_repaint_test.dart` and all tests. On Android profile builds use Flutter DevTools Performance to compare frame build/raster time and jank on 8x8, 10x10 and 11x11 boards, ideally 100 actions each. Target <16.7 ms per frame at 60 Hz; profile real low-end hardware. No measured FPS improvement claimed yet.

## Remaining
CustomPainter still redraws the entire board layer each movement tick; later consider static/dynamic layer splitting only if raster time remains high. TextPainter markers are created during paint. Avoid Flame migration without measured need.
