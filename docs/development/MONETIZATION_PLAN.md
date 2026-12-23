> **Tarihsel tasarım belgesi:** Güncel entegrasyon durumu için [CURRENT_STATUS.md](CURRENT_STATUS.md) ve [MARKET_BILLING_V038.md](MARKET_BILLING_V038.md) belgelerine bakın.

# OKIVA monetization integration plan

## Current status (v0.40.0)

- Rewarded AdMob helper-card grants are gated on the SDK reward callback.
- Google Play consumable helper-card purchases use RevenueCat's Flutter SDK.
  The app requires `REVENUECAT_ANDROID_API_KEY` and matching non-subscription
  products; neither is configured in this workspace, so purchases stay
  disabled by default.
- Each successful purchase grant is deduplicated by RevenueCat transaction ID
  in the local EconomyStore. This does not provide cross-device recovery,
  reinstall recovery, or refund reconciliation. A RevenueCat webhook-backed
  ledger remains a production-readiness item.
- Do not add RevenueCat secret keys (`sk_...`) to the app. Only a public
  platform SDK key may be compiled into the client.

See [MARKET_BILLING_V040.md](MARKET_BILLING_V040.md) for setup and verification.

## Historical v0.16.0 plan

Status: **interfaces and safe disabled defaults only**. No live ads or store purchases are enabled.

## Rewarded AdMob
- Keep zero-heart choices: free restart or user-initiated rewarded ad granting +3 hearts.
- Install `google_mobile_ads` only after verifying current Flutter/Android compatibility.
- Configure Android AdMob app ID in manifest and initialize MobileAds; use Google's **test rewarded unit** during development.
- Preload `RewardedAd`, dispose on dismiss/failure, reload after consumption.
- Grant +3 **only** from `onUserEarnedReward` (and optionally verified SSV). Never grant on button press, show, dismissal, or failure.
- Prevent concurrent reward requests and double-grants; persist an idempotent request/transaction ID for any server-backed reward ledger.
- Consent and regional privacy flow must be implemented before production ads. No forced ad; restart always available.
- Test: no fill, offline, close early, duplicate callback, app background, network reconnect, consent refusal.

## RevenueCat / Google Play Billing
- Install compatible `purchases_flutter` only after Flutter, Kotlin and compileSdk versions are checked.
- Create Google Play Console in-app products and RevenueCat offerings; never hardcode prices or secret keys.
- IDs in `lib/services/monetization/monetization_contracts.dart` are proposed, not configured products.
- Verify entitlements from RevenueCat CustomerInfo for durable no-interstitial purchase; consumable helper grants require durable transaction-ID deduplication and restore/reconciliation design.
- Removing interstitial ads does NOT remove optional rewarded ads.
- Purchase and restore flows must handle cancellation, pending payment, offline, refunds, account changes, and duplicate callbacks.
- No real-money checkout or automatic test grants in this build.

## Release blockers
- Real SDK integration, privacy/consent and store listings, entitlement/grant reconciliation, 25-language storefront copy, device tests, Play internal testing, and analytics/Crashlytics are pending.
- Disable admin mode in all release builds and verify via `flutter build appbundle --release`.

## References
- https://developers.google.com/admob/flutter/rewarded
- https://www.revenuecat.com/docs/getting-started/installation/flutter
- https://www.revenuecat.com/docs/getting-started/making-purchases
