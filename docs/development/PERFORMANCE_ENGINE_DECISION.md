# Rendering and engine decision (v0.16.0)

**Decision: stay with Flutter CustomPainter for now.** A mostly static, turn-based board does not justify a permanent 60 FPS game loop. Flame is an option if future animation/particle complexity becomes significant.

Implemented:
- Decode each 100-level asset pack once per process using a shared future cache; do not repeatedly parse on navigation.
- PuzzleSolver memoizes compact `(present, thawed)` BigInt bitset states and returns an explicit limit status.
- Solver remains offline only, never invoked in `build` or `paint`.

Measure on representative Android low/mid-range hardware:
- Flutter DevTools performance overlay: target 16.7 ms/frame at 60 Hz; record p95 build/raster times during 50 consecutive arrow taps.
- Record input-down-to-visible-response latency (goal under 100 ms), memory before/after 100 level transitions, jank, and package size.
- Keep board in a stable SizedBox; isolate canvas via RepaintBoundary; avoid per-frame JSON parsing or audio allocations.
- If measured raster p95 remains over budget after profiling and paint isolation, prototype Flame GameWidget **for board only** behind a renderer interface; retain Flutter screens and puzzle domain.

Flame docs: https://docs.flame-engine.org/latest/ and https://docs.flame-engine.org/latest/flame/game_widget.html
