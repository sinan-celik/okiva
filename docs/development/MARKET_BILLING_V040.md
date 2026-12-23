# OKIVA Market billing v0.40.0

## Provider and client flow

- Google Play consumable helper-card purchases go through RevenueCat's Flutter
  SDK (`purchases_flutter`), not `in_app_purchase` or a custom token-verification
  URL.
- The Android RevenueCat **public SDK key** is read from
  `REVENUECAT_ANDROID_API_KEY`. It is public app configuration, not a secret;
  never put a RevenueCat secret key (`sk_...`) in the app or this repository.
- Purchases remain unavailable unless the SDK key is configured and RevenueCat
  returns the matching non-subscription store product. Store-returned localized
  prices are shown; a product at the local 999-card balance cap cannot be
  purchased.
- After `Purchases.purchase` returns a `StoreTransaction`, the app checks its
  product ID and transaction ID, then applies one five-card grant using
  `revenuecat_<transactionIdentifier>` as the `EconomyStore` idempotency key.
  The Market reports success only when that grant is saved or the same
  transaction was already credited. Cancellation and failed/mismatched
  transactions grant nothing.
- These SKUs are consumables, not durable RevenueCat entitlements. The app
  intentionally has no restore button for them. Local transaction claims and
  balances live in SharedPreferences; they do not guarantee cross-device
  delivery, reinstall recovery, or refund reversal.

## Configuration

1. Create the RevenueCat project and Android app, connect Google Play, and
   configure these exact non-subscription product identifiers:
   `okiva_hint_5`, `okiva_eraser_5`, `okiva_path_clearer_5`.
2. For a local build, copy
   `config/revenuecat.local.example.json` to
   `config/revenuecat.local.json` and set its Android public SDK key. The local
   file is ignored by Git.
3. Build with
   `flutter run --debug --dart-define-from-file=config/revenuecat.local.json`.
   Use a RevenueCat Test Store key only in debug; release builds fail closed
   for keys beginning with `test_`.
4. Use RevenueCat Test Store first, then Google Play license testers and a
   closed test track. Verify success, cancellation, unavailable products,
   repeated transaction delivery, full card balance and app restart.
5. Before promising account-wide recovery, refund handling or secure
   cross-device balances, add a server-side RevenueCat webhook/transaction
   ledger with authenticated, idempotent event processing. No such backend is
   included in this source package.

The app currently has no RevenueCat project key or configured Play products,
so purchase buttons stay disabled by default. An SDK integration and debug
build do not mean real checkout has been tested or is production-ready.

## Chain mechanic verification

The synchronized groups remain two-arrow atomic moves. Automated coverage now
includes the shipped **334 chain-enabled levels / 361 groups**, arrow hit
selection from either group member, and rasterized checks for blue/amber
connectors. This does not replace phone-size readability and physical touch
testing.

## References

- [RevenueCat Flutter installation](https://www.revenuecat.com/docs/getting-started/installation/flutter)
- [RevenueCat Flutter purchases](https://www.revenuecat.com/docs/getting-started/making-purchases)
- [RevenueCat SDK configuration](https://www.revenuecat.com/docs/getting-started/configuring-sdk)
- [RevenueCat webhooks](https://www.revenuecat.com/docs/integrations/webhooks)
