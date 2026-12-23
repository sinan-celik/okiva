# OKIVA v0.31 Refactoring

Scope: help-card orchestration only. No large architectural rewrite. `HelpActionService` is a stateless domain coordinator and keeps card validation/consumption out of `GameScreen`. The screen still owns game lifecycle, animation controllers, navigation and platform integration.

Known limitations: card consumption and game mutation are not a single transaction; after a rare mutation failure the card can be spent. `EconomyStore` is a local SharedPreferences record, not a durable purchase ledger. Before release, run `flutter analyze`, `flutter test`, upgrade migration tests, and Android device smoke tests.

Next: isolate progression and game lifecycle, add fake-inventory injection for deterministic tests, then consider RepaintBoundary profiling. Avoid Flame migration until measured frame times warrant it.
