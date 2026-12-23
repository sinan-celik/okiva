> **Tarihsel tasarım belgesi:** Güncel entegrasyon durumu için [CURRENT_STATUS.md](CURRENT_STATUS.md) ve [MARKET_BILLING_V038.md](MARKET_BILLING_V038.md) belgelerine bakın.

# Market integration contract (current at v0.40.0)

The new `MarketScreen` is a **presentation component**, not a working billing backend.

- Provide `MarketItem` counts from the existing `EconomyStore`, not a second balance cache.
- Provide `MarketMilestone` rows from the existing `AchievementRewards` 20-milestone catalog; do not duplicate or invent reward amounts.
- Provide all labels from the host's `AppLocalizations` to preserve the 30-language system. No untranslated UI keys have been added to the existing ARB files in this add-on.
- `onRewardedAd` must grant only after a confirmed Google Mobile Ads `onUserEarnedReward` callback, with idempotent transaction ID tracking.
- `onPurchase` must report success only after RevenueCat returns the matching consumable `StoreTransaction` and the transaction-ID grant is persisted (or was already credited). Do not use subscription entitlements for these consumables; return false on cancel or failed/mismatched transactions.
- If an integration is unavailable, pass `null`; the relevant button stays disabled.
- `onRefresh` reloads authoritative balances after successful grant.
- The UI makes no promise of timed hint replenishment. The host should explain the actual policy: milestone rewards, confirmed rewarded ads, and verified purchases. A timed refill must not be advertised until implemented.
- The host integration is in `OkivaMarketScreen`; RevenueCat SDK key and live store products have not been configured.

## Release gate

No RevenueCat Test Store/Play checkout or physical-device purchase has been performed. Local transaction claims do not provide cross-device recovery or refund reconciliation. Do not mark billing production-ready until the configured store flow and recovery policy are tested.
