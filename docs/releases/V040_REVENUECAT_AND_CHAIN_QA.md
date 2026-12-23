# OKIVA v0.40.0 — RevenueCat and chain verification

- Version is `0.40.0+42`; level IDs, level data, progress keys and economy
  schema are unchanged.
- Replaced direct `in_app_purchase` and the `MARKET_VERIFY_URL` token-forwarding
  contract with RevenueCat Flutter SDK `purchases_flutter: ^12.6.0`.
- RevenueCat public Android key is supplied locally with
  `REVENUECAT_ANDROID_API_KEY`; no project key or store product configuration
  was supplied. Purchases remain disabled by default. A matching RevenueCat
  non-subscription product and available local card capacity are required.
- Helper-card grants are keyed by RevenueCat transaction ID in the local
  economy ledger. This is not a secure cross-device ledger; webhook-backed
  recovery and refund reconciliation remain open.
- Added tests for missing configuration, product availability, transaction
  matching, idempotent grants, and card-capacity handling.
- Added Dart solver and `PuzzleGame` replay for all 334 shipped chain-enabled
  levels (361 groups), tap-hit testing for either member, and painter pixel
  checks for both connector colors.
- The full Flutter suite (68 tests), format check, analyzer, Android debug APK
  build, and Markdown/static quality check passed.
- A physical-device integration smoke test passed on a Samsung SM A546E
  (Android 16 / API 36): tapping each member of level 1001's synchronized pair
  removed both arrows atomically.
- No Google Play checkout, RevenueCat Test Store, broad physical-device visual
  QA, refund, reinstall recovery, webhook, or production purchase test was
  performed.
