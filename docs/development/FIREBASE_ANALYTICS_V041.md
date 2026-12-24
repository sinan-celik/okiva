# Firebase Analytics and Crashlytics v0.41

**Package version:** `0.41.0+43`  
**Platform prepared:** Android  
**Project status:** SDK and event wiring are present; the `okiva-game` Firebase
project and Android app `com.fizosoft.okiva` are configured. Collection is disabled until both the local build
flag and the user's Settings consent are enabled.

## Consent and privacy

- Settings contains one explicit, revocable opt-in for usage analytics and
  crash reports. The preference is stored locally as
  `firebase_telemetry_consent_v1` and defaults to `false`.
- Android manifest defaults also disable Firebase Analytics and Crashlytics.
  The SDK is initialized only when `OKIVA_FIREBASE_ENABLED=true`; collection is
  then enabled only for a user who opted in.
- Revoking consent disables both SDKs, restores the previous Flutter/platform
  error handlers, and deletes unsent Crashlytics reports from the device.
- `app_language` is the selected OKIVA language. `country` is the device's
  system-locale region code (for example `US`), not GPS or verified residence;
  it is omitted when the system locale has no region.
- OKIVA does not send names, email addresses, GPS coordinates, purchase
  receipts, RevenueCat transaction identifiers, or user IDs. Firebase SDKs can
  collect app-instance and device/diagnostic metadata after opt-in; explain
  that processing in the privacy notice and obtain any legally required
  consent. Existing data already uploaded to Firebase is not erased by
  revoking future collection.
- The consent strings are translated in all 30 ARBs. Native-speaker and legal
  review remain required before release.

## Event contract

| Event/property | When it is recorded | Parameters |
|---|---|---|
| `app_start` | App startup, if consent and Firebase configuration are enabled | none |
| `game_start` | A gameplay screen opens | none |
| `level_start` | A level loads successfully, including a restart | `level_id` |
| `purchase` | A new RevenueCat transaction is granted to the local card balance | item/product ID, card type, quantity, price/currency when returned, provider |
| `ad_impression` | AdMob reports an actual rewarded or interstitial impression | `ad_format=rewarded` or `interstitial`, `ad_platform=admob` |
| `rewarded_ad_earned` | AdMob invokes the earned-reward callback | reward type and amount |
| `app_language` | User property | selected app language, including `zh_Hant` |
| `country` | User property | uppercase system-locale region code; no GPS |

Each successful level load emits one `level_start`; Firebase event counts
grouped by `level_id` provide per-level play counts. Purchase events are emitted
only for a newly applied grant, not for a transaction already present in the
local idempotency ledger. No transaction ID is sent to Analytics.

## Local Android setup

1. Create an Android app in Firebase for package ID `com.fizosoft.okiva`.
2. Run `flutterfire configure --project=okiva-game --platforms=android
   --android-package-name=com.fizosoft.okiva` and keep the generated
   `lib/firebase_options.dart` and `android/app/google-services.json`.
3. Copy `config/firebase.local.example.json` to the ignored
   `config/firebase.local.json`, then set `OKIVA_FIREBASE_ENABLED` to `"true"`.
4. Start the `okiva (firebase debug)` launch configuration or run:

   ```powershell
   flutter run --debug --dart-define-from-file=config/firebase.local.json
   ```

The Firebase API key is client configuration, not an Admin SDK/service-account
secret, but the local file is ignored to keep project-specific config out of
Git. Never add service-account JSON, private keys, or production credentials to
the Flutter client.

## Remaining Firebase setup and verification

- Live Analytics DebugView events, Crashlytics reports, and physical-device
  consent/revocation flow have not been tested.
- The Firebase Crashlytics Android Gradle plugin is configured, but native
  mapping/symbol upload must still be completed for release builds.
  `google-services.json` is ignored by `android/.gitignore`.
- iOS is not present in this project and is not configured.
- Before release, verify consent-off produces no events/reports, consent-on
  produces each documented event, revocation stops collection, and the privacy
  policy/store disclosures match SDK behavior.

Automated local coverage: `test/app_telemetry_test.dart` verifies consent
gating, event schema and disabled builds; `test/settings_telemetry_consent_test.dart`
verifies the default-off setting and revocation.

## v0.41.6 policy decision — 24 December 2026

- The user selected a target of enabling Analytics and Crashlytics by default
  after the public privacy policy, Play Data safety disclosures and applicable
  regional requirements are ready.
- This is not enabled in the app yet. The public policy URL was not provided,
  and the user targets Türkiye plus EU/EEA. Until these items are verified,
  keep the manifest/build defaults and current collection behavior disabled.
- Once enabled, keep an easy-to-find opt-out. Do not obstruct dismissal or
  condition game rewards on telemetry acceptance.
- Analytics/Crashlytics do not need an Android runtime permission; this does
  not remove Play's data-disclosure requirements or applicable regional
  privacy requirements.
- No code or collection behavior changed in this planning update.
- Full record: [telemetry policy decision v0.41.6](../releases/V0416_TELEMETRY_POLICY.md).

## v0.41.7 policy draft

An unpublished implementation-based draft is available at
[`docs/privacy/PRIVACY_POLICY_DRAFT.md`](../privacy/PRIVACY_POLICY_DRAFT.md).
It contains unresolved publisher, contact, retention and SDK-data placeholders.
Do not enable Firebase collection or publish the draft until those are resolved
and the Play Data safety form and applicable regional requirements are checked.
