# Historical: OKIVA Market Billing v0.38.0

> This describes the superseded direct Google Play billing / custom verifier
> flow. Current RevenueCat integration and configuration are documented in
> [MARKET_BILLING_V040.md](MARKET_BILLING_V040.md). Keep this page as the v0.38
> historical record; do not follow its `MARKET_VERIFY_URL` instructions.

## Rewarded cards
- `MarketGrants.rewarded` invokes the existing AdMob rewarded-ad service; only `onUserEarnedReward` enables a single +1 card grant. No reward on ad load, close or failed show.
- AdMob debug test IDs remain in `AdConfig`; production uses `ADMOB_ANDROID_REWARDED_ID` and `ADS_ENABLED` dart defines.
- This is a **client-side** ad grant. For production fraud resistance and durable reconciliation, enable AdMob SSV and verify callbacks on a server.

## Google Play consumable packs
- Three proposed Play Console consumable product IDs (not yet configured in Console): `okiva_hint_5`, `okiva_eraser_5`, `okiva_path_clearer_5`, each granting **five** corresponding cards.
- The app subscribes to `purchaseStream` on startup, queries products and displays Play-returned prices.
- Purchases are **disabled** unless `--dart-define=MARKET_VERIFY_URL=https://your-real-domain/...` is supplied. HTTPS server must validate purchase token against Google Play Developer API, verify package `com.fizosoft.okiva`, product, payment state and user ownership, and atomically deduplicate purchase token/grant ID in its database. Return JSON `{ "valid": true, "productId": "okiva_hint_5", "grantId": "unique-stable-id" }` only for a valid paid purchase. A client cannot safely provide this server functionality.
- Only after successful server verification is the local economy record updated once (claim ID and balance in one snapshot), then the purchase is completed and consumed. On failure it stays ungranted.
- Local `SharedPreferences` cannot provide secure cross-device delivery or refund reconciliation. A production backend should own and reconcile entitlements; the current local ledger is only a client cache.
- iOS purchases are deliberately disabled pending App Store receipt validation and StoreKit integration.
- Store products, prices, Google Play license testers, billing backend URL, app signing and Google Play release track must be configured externally.

## Build and validation
- Source package does not contain generated Android/iOS platform scaffolding. On a Flutter development machine, run `flutter create --platforms=android --org com.fizosoft .` if native platform files are absent, then review Android package ID and AdMob manifest app ID before building.
- `flutter pub get`, `flutter gen-l10n`, `flutter analyze`, `flutter test`, `flutter run`.
- Test ad completion, ad dismissal, unavailable ad, duplicate receipt, canceled purchase, pending purchase, invalid token, backend timeout, restore/replay and repeat consumable purchase on Play closed test track.
- Flutter analyze/tests and an Android debug build have since passed in the
  current workspace. Real Google Play backend/device integration remains
  unverified and is **not release-ready**.

## v0.38.1 review note
- The Market purchase button is disabled per product until a real Play Store price is returned; no phantom SKU can start a purchase.
- Flutter web guard prevents unsupported native billing calls.
- Existing historical README/AGENTS entries describe their own version, not the current release.
