# Privacy-policy draft v0.41.7+50

**Date:** 24 December 2026  
**Type:** Documentation-only; no app binary release.

## Change

- Added [`docs/privacy/PRIVACY_POLICY_DRAFT.md`](../privacy/PRIVACY_POLICY_DRAFT.md),
  an implementation-based draft for the existing Firebase, AdMob, RevenueCat
  and optional Play Games integrations.
- The draft is explicitly not publishable. Publisher legal name, public
  privacy contact, retention settings, exact SDK data handling, user-request
  processing and regional review remain unresolved; no facts were invented.
- The selected target is default-on Analytics/Crashlytics only after the
  disclosures and applicable Türkiye + EU/EEA requirements are ready.
  Collection remains default-off; this draft does not activate it.
- Consent dismissal/opt-out must stay easy. No gameplay reward is conditioned
  on telemetry acceptance. The existing three-of-each-card starter balance is
  already universal.
- RevenueCat's current SDK setup uses its anonymous App User ID. No OKIVA
  membership is required, but the local consumable balance is not cross-device
  or reinstall recovery.

## Validation and blockers

- `git diff --check` and `python tool/static_quality.py` passed.
- No Flutter build or tests were run; runtime behavior and SDK configuration
  did not change.
- Before enabling collection or publishing the policy: supply the real
  publisher name and privacy contact, resolve the marked retention/SDK/age
  details, publish the policy URL, complete Play Data safety for the release,
  and verify applicable regional requirements.
