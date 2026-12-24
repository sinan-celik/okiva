# AdMob test setup and production switch

> The source adapter is present and the Android manifest uses the registered
> OKIVA AdMob app ID `ca-app-pub-9577898832448553~3100157549`. The production
> Android rewarded and interstitial unit IDs are set in ignored
> `config/ads.prod.json`; debug builds continue to use Google's test units.
> Interstitials start only after 100 unique completions and are rate limited.
> Physical-device lifecycle, consent and reward verification remain pending; see
> [CURRENT_STATUS.md](CURRENT_STATUS.md).

The `google_mobile_ads` Flutter dependency and rewarded-ad adapter are included.
The Android scaffold already exists in the current workspace; only run
`flutter create` if starting from a source snapshot without native files.

## Android setup after extracting a fresh project
1. Run `flutter create --platforms=android --org com.fizosoft --project-name okiva .` if Android native files are missing.
2. For a fresh setup, use `python tool/configure_android_admob.py ca-app-pub-9577898832448553~3100157549` to set the OKIVA **app ID** in `android/app/src/main/AndroidManifest.xml`. For local testing, you can instead use the script without an argument to configure Google's official TEST app ID. The script is idempotent.
3. Run `flutter pub get` and `flutter gen-l10n`.
4. Run `flutter run --debug --dart-define-from-file=config/ads.dev.json` (add `--dart-define=OKIVA_ADMIN=true` to inspect all levels).
5. Rewarded test ad unit Android `ca-app-pub-3940256099942544/5224354917`, iOS `ca-app-pub-3940256099942544/1712485313`. Test ads can take time to preload; when unavailable the free restart remains usable.

## Switching to real ads
- `config/ads.prod.json` is an ignored local file. It is configured in this
  workspace with Android rewarded unit ID
  `ca-app-pub-9577898832448553/2638278065` and interstitial unit ID
  `ca-app-pub-9577898832448553/3794437901`; create it from
  `config/ads.prod.example.json` in other checkouts and add the appropriate
  production rewarded unit IDs. Do not commit this local configuration.
- The Android manifest already contains the registered OKIVA **app** ID (tilde `~`, not slash `/`). Re-run the script after `flutter create` or if you regenerate the native folder.
- Build with `flutter build appbundle --release --dart-define-from-file=config/ads.prod.json`.
- Release refuses to load a rewarded or interstitial ad when its production
  unit ID is missing. Debug always uses Google test units, even if production
  unit IDs are configured.
- Interstitial policy: wait for 100 unique completed levels, then at most one
  opportunity every 5 unique completions. Show only after a successful level
  and before loading the next one. A shared 5-minute cooldown applies after
  every rewarded or interstitial impression. If no interstitial is ready, skip
  that opportunity; do not delay or fail level progression.
- An ad-free purchase/entitlement is not implemented. Until it exists and is
  verified, helper-card purchases do not suppress interstitials.
- `--dart-define` values are **public configuration compiled into the app**, not a secure secret vault. Keep service-account keys, signing secrets and SSV verification credentials on a backend, never in Dart, JSON assets, or the app bundle.
- Before production: implement user consent/UMP, privacy policy, age handling, ad availability retries, and server-side reward verification if fraud resistance is needed.

## iOS (future)
Set `GADApplicationIdentifier` in `ios/Runner/Info.plist` to Google's test app ID during development and your real iOS app ID for release. iOS is not yet packaged/tested.

Official docs: https://developers.google.com/admob/flutter/quick-start and https://developers.google.com/admob/flutter/rewarded
