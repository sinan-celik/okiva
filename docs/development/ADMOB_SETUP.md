# AdMob test setup and production switch

> The source adapter is present and the Android debug APK builds with Google's
> test app ID. Physical-device lifecycle, consent and production reward
> verification remain unverified; see [CURRENT_STATUS.md](CURRENT_STATUS.md).

The `google_mobile_ads` Flutter dependency and rewarded-ad adapter are included.
The Android scaffold already exists in the current workspace; only run
`flutter create` if starting from a source snapshot without native files.

## Android setup after extracting a fresh project
1. Run `flutter create --platforms=android --org com.fizosoft --project-name okiva .` if Android native files are missing.
2. Run `python tool/configure_android_admob.py` to insert Google's official TEST **app ID** `ca-app-pub-3940256099942544~3347511713` into `android/app/src/main/AndroidManifest.xml`. This script is idempotent.
3. Run `flutter pub get` and `flutter gen-l10n`.
4. Run `flutter run --debug --dart-define-from-file=config/ads.dev.json` (add `--dart-define=OKIVA_ADMIN=true` to inspect all levels).
5. Rewarded test ad unit Android `ca-app-pub-3940256099942544/5224354917`, iOS `ca-app-pub-3940256099942544/1712485313`. Test ads can take time to preload; when unavailable the free restart remains usable.

## Switching to real ads
- Create `config/ads.prod.json` locally from `config/ads.prod.example.json`. Do not commit it. Add your real rewarded ad unit IDs.
- Run `python tool/configure_android_admob.py ca-app-pub-YOUR_APP_ID` using your real AdMob **app** ID (tilde `~`, not slash `/`). Do this after `flutter create`, and repeat if you regenerate the native folder.
- Build with `flutter build appbundle --release --dart-define-from-file=config/ads.prod.json`.
- Release refuses to load a rewarded ad when no production unit ID is provided. Debug always uses Google test units, even if a production unit ID is configured.
- `--dart-define` values are **public configuration compiled into the app**, not a secure secret vault. Keep service-account keys, signing secrets and SSV verification credentials on a backend, never in Dart, JSON assets, or the app bundle.
- Before production: implement user consent/UMP, privacy policy, age handling, ad availability retries, and server-side reward verification if fraud resistance is needed.

## iOS (future)
Set `GADApplicationIdentifier` in `ios/Runner/Info.plist` to Google's test app ID during development and your real iOS app ID for release. iOS is not yet packaged/tested.

Official docs: https://developers.google.com/admob/flutter/quick-start and https://developers.google.com/admob/flutter/rewarded
