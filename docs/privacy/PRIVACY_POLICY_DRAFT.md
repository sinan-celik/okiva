# OKIVA Privacy Notice — DRAFT, NOT FOR PUBLICATION

**Draft date:** 24 December 2026  
**Draft applies to:** OKIVA Android  
**Publication status:** Blocked; required publisher/contact and service
configuration details are not yet confirmed.

> This is an implementation-based drafting aid, not legal advice or a final
> privacy policy. Do not publish it until every `[FILL IN]` and `[VERIFY]`
> marker is resolved, the final app behavior and Play Console Data safety form
> are checked against it, and qualified review is completed for Türkiye and
> EU/EEA distribution.

## Publisher and contact

- **Publisher/data controller:** [FILL IN: exact legal name and country]
- **Privacy contact:** [FILL IN: monitored public email or request URL]
- **Effective date:** [FILL IN]
- **Public policy URL:** [FILL IN after publication]

## About OKIVA and accounts

OKIVA is a Flutter puzzle game published by the publisher named above. Core
game progress and helper-card balances are stored locally on the device.
Players do not need to create an OKIVA membership to play or purchase.

The RevenueCat SDK is configured without a custom App User ID and creates an
anonymous ID for purchase attribution. This is not a cross-device account.
The app's current consumable-card balance and transaction-claim record are
stored locally and do not guarantee recovery after reinstall or synchronization
between devices.

## Information processed

The exact information processed depends on which optional services are enabled
in the published build. Confirm the final SDK settings and Play Data safety
answers before publication.

### Stored on the device

The app stores gameplay progress, completed levels, settings, achievements and
helper-card balances using local app storage. Clearing app data can remove
these records. Device backup and restore behavior depends on Android and user
backup settings; OKIVA does not promise that local records will be recoverable.

### Firebase Analytics and Crashlytics

As of the v0.41.7+50 source, Analytics and Crashlytics are implemented but
collection defaults to off and requires local Firebase configuration plus the
in-app telemetry setting. The product decision is to consider default-on
collection only after this notice, Play Data safety disclosures and applicable
regional requirements are ready. **Do not treat this draft as permission to
enable collection.**

When enabled, OKIVA's documented Analytics events include app/game starts,
level starts (`level_id`), successful helper-card purchases (product/card,
quantity, and price/currency when returned), actual ad impressions (format and
platform), and earned rewarded-ad callbacks (reward type and amount). User
properties include the selected app language and a region code derived from
the device's system locale, not GPS.

OKIVA does not intentionally send a player's name, email, GPS coordinates,
payment-card details, purchase receipt, RevenueCat transaction ID or custom
user ID to Analytics. Firebase SDKs may process app-instance identifiers,
device/diagnostic information and crash reports. **[VERIFY the exact data
categories, retention settings, processor terms and Data safety declarations
for the SDK versions in the release build.]**

If telemetry is enabled, the app will provide a clear notice and an easy-to-find
setting to turn it off. Where applicable law requires prior consent, collection
must wait for that consent. Declining telemetry will not block gameplay or
reduce a reward.

### Advertising

OKIVA integrates Google Mobile Ads for rewarded and interstitial ads. Google
may process information through its SDK to serve, measure, secure and limit
advertising. Debug builds use Google's test ad units; production uses the
publisher's configured ad units.

**[VERIFY before release:** exact data categories and purposes in the current
Google Mobile Ads SDK, whether personalized advertising is enabled, consent
management (including any required UMP flow), regional controls, and the
corresponding Play Data safety answers.]**

### Purchases and RevenueCat

When purchases are enabled, Google Play processes payment details. OKIVA does
not receive full payment-card numbers. RevenueCat processes purchase and
product information to provide its purchase SDK and dashboard services. The
app receives product and transaction identifiers needed to grant helper cards;
the current app keeps its idempotency claims and balances in local storage.
**[VERIFY exact RevenueCat data processing, retention, sharing and the Google
Play product setup before enabling purchases.]**

### Google Play Games

Play Games achievements are optional and depend on sign-in and Console
configuration. If enabled, Google Play Games processes the account and
achievement information needed for sign-in and achievement synchronization.
Core local progress should remain available without sign-in.
**[VERIFY the exact sign-in UX and data handling before release.]**

### Notifications

Firebase Cloud Messaging and push notifications are not currently implemented.
This notice must be updated before adding push tokens, notification delivery,
or related data processing. Android notification permission is a separate
choice from Analytics/Crashlytics settings.

## Why information is processed and service providers

The services above support gameplay and local progress, optional purchases,
advertising, crash diagnosis, usage measurement, and optional Play Games
achievements. Google Firebase, Google Mobile Ads, Google Play and RevenueCat
may process data as service providers under their applicable terms and privacy
notices.

**[VERIFY:** the publisher's legal role, processor/controller roles, any
international transfers, exact purposes, and any other recipients before
publication.]**

## Choices and consent

Telemetry is currently disabled by default in the source configuration. The
planned default-on behavior is not active until the required disclosures and
regional requirements have been verified. The final app must honor choices
required by law and make any available opt-out easy to find. The consent prompt
must be dismissible; the app must not repeatedly pressure users or condition
gameplay rewards on telemetry acceptance.

Advertising and notification choices, when implemented, must be explained and
managed separately from Analytics/Crashlytics.

## Retention, deletion and user rights

- **Firebase Analytics retention:** [FILL IN/VERIFY in Firebase project settings]
- **Crash report retention:** [FILL IN/VERIFY service retention]
- **RevenueCat and purchase records:** [FILL IN/VERIFY provider retention and
  transaction-recovery behavior]
- **Local game data:** held in Android app storage; clearing app data removes
  local records, subject to device backup behavior.
- **Privacy request route:** [FILL IN: monitored contact or request URL]

Depending on where a player lives, they may have rights to access, correct,
delete, restrict or object to certain processing. Contact the publisher using
the address above. **[FILL IN:** the publisher's process and response periods
for requests under applicable Turkish and EU/EEA law.]**

There is no OKIVA membership account to delete. Provider-held data and local
device data may have separate deletion processes; explain and test those
processes before publication. Do not promise deletion that the publisher cannot
perform.

## Children

**[FILL IN/VERIFY:** intended age group, whether the app is directed to
children, and applicable store/family requirements. Do not publish this notice
until the answer is confirmed.]**

## Security and changes

The publisher should describe only security measures that are actually
implemented. No online account password or payment-card number is stored by
OKIVA. This notice must be updated when SDKs, events, ads, purchases,
notifications, data retention, or release behavior changes.

## Publication checklist

- [ ] Replace all `[FILL IN]` and `[VERIFY]` markers with confirmed facts.
- [ ] Publish at a stable public HTTPS URL and add the same URL in Play Console.
- [ ] Complete Play Data safety for the exact release artifact and every SDK.
- [ ] Verify Firebase collection defaults, opt-out, retention and deletion.
- [ ] Verify Google Mobile Ads consent/personalization behavior by region.
- [ ] Verify RevenueCat/Play purchase processing and user recovery limitations.
- [ ] Confirm the age group, publisher identity, contact route and regional
      rights process.
- [ ] Obtain qualified review for Türkiye and EU/EEA before enabling telemetry
      by default.
