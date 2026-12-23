# OKIVA v0.40 mobile architecture review

**Review date:** 23 December 2026  
**Review scope:** RevenueCat/store boundary, market grant semantics, synchronized
chain domain/painter/gameplay path, relevant tests and current integration docs.  
**Review status:** Review completed before implementation; follow-up status is
recorded below.

## Findings

### High: Purchase integration does not use the selected billing provider

`market_purchases.dart` currently uses `in_app_purchase`, calls a custom
`MARKET_VERIFY_URL`, and sends the raw store verification token to that
endpoint. This conflicts with the earlier RevenueCat decision in
`MONETIZATION_PLAN.md` and the desired product direction. No RevenueCat SDK
configuration, offerings, or purchase calls exist in the app.

**Required:** Replace the store-specific adapter with RevenueCat's Flutter SDK;
keep the flow disabled until a public RevenueCat SDK key and configured products
are present. Never ship a RevenueCat secret key. Treat a successful store
launch as pending, not as a completed helper-card grant.

### High: Store-flow launch is confused with a completed purchase grant

`MarketPurchases.buy` returns `buyConsumable`'s boolean. `MarketScreen._claim`
interprets `true` as a completed verified grant and refreshes the balance even
though the purchase stream may not have delivered or validated a transaction.
The UI and gateway therefore have no distinct pending, canceled, failed, and
granted states.

**Required:** The Market callback must report success only after RevenueCat
returns a successful transaction and the transaction has been durably
deduplicated and credited. Cancellation should not be reported as a grant.

### Medium: Consumable transaction reconciliation needs an explicit boundary

The store items are consumable helper-card packs, not durable entitlements.
CustomerInfo entitlement checks alone cannot prove that an individual
consumable grant has been applied. The existing SharedPreferences ledger is
device-local and cannot guarantee deduplication after reinstall or across
devices.

**Required:** Key grants by a stable RevenueCat/store transaction identifier.
Document the local-ledger limitation and keep any cross-device/refund guarantee
out of the product claim until a server-side RevenueCat webhook or equivalent
reconciliation service exists.

### Medium: Market errors lose diagnostic detail

`MarketScreen._claim` catches all callback errors and converts them to the same
generic failure snackbar without logging. This makes store/configuration
failures hard to diagnose.

**Required:** Preserve the generic localized user message while logging the
exception for developer diagnostics; do not log purchase tokens or credentials.

### Medium: Synchronized-chain validation is strong in Python but incomplete in
the Dart presentation path

The shipped corpus contains **334 chain-enabled levels and 361 synchronized
pairs**. The independent Python solver understands chain groups and the
full-corpus validation gate covers these levels. Dart tests cover atomic
movement, one blocker, invalid groups and one solver replay, but there is no
test for the painted connector/group colors or replay of the shipped chain
solutions through `PuzzleGame`.

**Required:** Add a painter-visible regression test and replay the independent
solutions for all shipped chain-enabled assets through the Dart game rules.
This validates domain/runtime parity; it does not replace physical-device
readability and touch testing.

### Low: Current market documentation mixes old and current contracts

`MARKET_BILLING_V038.md` documents direct Play token verification, while the
current plan points to RevenueCat. `MARKET_INTEGRATION.md` also describes an
18-milestone catalog although the live catalog has 20.

**Required:** Mark v0.38 material as historical and put the current RevenueCat
contract, product configuration requirements, consumable limitations and
verification status in the v0.40 current docs.

## Review conclusion

No evidence from this focused review indicates that synchronized groups are
removed non-atomically in current gameplay. Their domain implementation and
independent Python reference solver agree on the core rule. Automated billing
gating, chain asset/painter coverage and a focused device tap test have now
been added. Broad physical-device readability and production billing remain
unverified.

## Follow-up status

- Replaced the custom token-verifier/in-app-purchase path with
  `purchases_flutter`; transaction success now requires a matching product and
  non-empty RevenueCat transaction ID plus an idempotent local grant.
- Purchases remain disabled without a public Android SDK key and matching
  non-subscription products. A test key is rejected in release builds.
- Added a card-capacity gate and diagnostic logging for purchase/grant failures.
- Replayed the Dart solver and game rules for all 334 shipped chain levels /
  361 groups; tested either-member hit selection and rendered blue/amber
  connectors.
- On Samsung SM A546E (Android 16 / API 36), tapped each chain member in level
  1001 in turn; both tests removed the pair together. Flutter's 68-test suite,
  analyzer, formatter, debug APK build and static documentation check passed.
- Remaining: no RevenueCat account key/products, Test Store or Play checkout,
  webhook-backed recovery, refund reconciliation, or physical-device
  readability QA beyond the focused chain interaction smoke test.
