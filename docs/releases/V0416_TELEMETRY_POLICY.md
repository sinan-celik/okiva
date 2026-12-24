# Telemetry policy decision v0.41.6+49

**Date:** 24 December 2026  
**Type:** Documentation/planning only; no app binary release.

## Decision

- The user prefers Firebase Analytics and Crashlytics to be enabled by default
  after required disclosures are ready.
- Distribution target: Türkiye and EU/EEA.
- This preference does not change current behavior. Collection remains
  default-off because the public OKIVA privacy-policy URL is not provided and
  the applicable regional requirements have not been verified.
- Google Play does not present Firebase Analytics/Crashlytics as an Android
  runtime permission. It does require accurate Play Data safety and privacy
  disclosures for data collected by the app and its SDKs. Applicable privacy
  law may additionally require consent; do not assume disclosure alone is
  sufficient in every target region.
- After review and enablement, make collection status and opt-out easy to find.
  Do not block dismissing the prompt, repeatedly pressure users, or condition
  game rewards on accepting telemetry.
- The user selected a universal starter gift. Fresh installs already receive
  three of each helper card; no consent-related reward or extra grant was
  implemented.

## RevenueCat identity clarification

- The existing Flutter SDK configuration passes the public API key without a
  custom App User ID. RevenueCat creates and caches an anonymous ID, so an
  OKIVA membership is not necessary for checkout.
- Anonymous identity is not a cross-device account. Reinstall can create a new
  anonymous ID; the current consumable-card balance and claim ledger are local
  SharedPreferences data and do not provide reinstall recovery or syncing.
- RevenueCat documentation: [Identify customers with App User IDs](https://www.revenuecat.com/docs/customers/identifying-customers).

## Blocker and validation

- Required next input: a public privacy-policy URL that covers Firebase SDK
  collection and the app's other third-party SDKs; then confirm Play Data
  safety entries and region-specific requirements before changing defaults.
- `git diff --check` and `python tool/static_quality.py` passed.
- No Flutter build or tests were run; this update changed documentation only.

## References

- [Google Play User Data policy](https://support.google.com/googleplay/android-developer/answer/10144311)
- [Google Play Data safety requirements](https://support.google.com/googleplay/android-developer/answer/10787469)
- [Firebase Analytics Android collection controls](https://firebase.google.com/docs/analytics/android/configure-data-collection)
