# OKIVA v0.41.4+47 — Interstitial ad pacing

**Date:** 24 December 2026

## Changes

- Added Android interstitial unit
  `ca-app-pub-9577898832448553/3794437901` to ignored local
  `config/ads.prod.json`; debug builds use Google's official test interstitial.
- Interstitial opportunities begin after 100 unique completed levels and occur
  every five unique completions, only after a successful level and before the
  next level loads.
- A persisted five-minute cooldown is shared with rewarded-ad impressions.
  Unavailable ads are skipped and do not delay progression.
- Added consent-gated Firebase Analytics logging for interstitial impressions.
- No ad-free purchase entitlement is configured; helper-card purchases do not
  suppress interstitials.
- Bumped package version from `0.41.3+46` to `0.41.4+47`. Added append-only
  versioned change notes while preserving earlier entries.

## Validation

- `flutter analyze`: passed.
- `flutter test`: all 75 tests passed, including new frequency policy coverage.
- `python tool/static_quality.py`: passed.
- `flutter build apk --release --dart-define-from-file=config/ads.prod.json`:
  passed.

## Still pending

- Verify ad loading, dismissal, impression, rewarded-ad cooldown, consent, and
  level progression on a physical Android device.
- Add and validate a RevenueCat ad-free entitlement before exempting any paid
  user. The current billing setup does not identify prior helper-card buyers
  as ad-free.
- The production ad configuration is ignored by Git and must be set up on
  other clones.
