# OKIVA v0.35.0: synchronized chain rule and engineering status

## Rule
`mechanics.chainGroups: [[1,2],[5,8]]` binds exactly two distinct arrows per group. Both must be individually unfrozen, unlocked, and have unobstructed outward paths; arrows in the same group do not block one another. Tapping either starts both in the same 300 ms animation and removes both atomically. One tap is one move; failure costs at most one life. Group colors alternate blue and amber; an animated dashed line connects centers during the move. Existing `linkedArrows` is a separate legacy one-way prerequisite and is NOT silently migrated.

## Included
- Domain parsing, validation, group movement and removal, painter integration, regression tests.
- Existing 1,000 level JSON files are unchanged. New group format can be used by level authors; no existing level has been silently rewritten.
- Existing `move.wav` is used. A distinct chain sound is not included.
- No new localization keys introduced; 30 ARBs unchanged.

## Not verified / open technical debt
- Flutter SDK unavailable here: `flutter analyze`, `flutter test`, device UI/FPS and accessibility verification outstanding.
- Need solver and level generator support for `chainGroups` before adding group levels to production; existing Python solver understands legacy `linkedArrows`, not synchronized groups.
- Existing sound, Play Games, AdMob, RevenueCat, native translation QA, CI, economy transaction robustness, and full game screen decomposition still require validation or further work.
- Animated dashed line currently moves during the group exit animation; persistent idle pulsing would need an independent low-cost animation controller.

## Release gate
Do not label as production ready until Dart tests pass and chain-enabled level packs are solved and device-tested. No unsupported claims of completed integration.
