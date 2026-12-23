# OKIVA v0.38.1 documentation audit and code review

## Corrected in this source revision
- Current-status doc supersedes stale 1000-level, 18-reward and disabled-ad claims in historical narrative. Chronological release notes retained.
- Purchase buttons now require SKU-specific Play Store price, not merely Billing availability.
- Web guard added for Android-only billing; unknown localization identifiers, broken relative imports and Markdown links checked in CI.
- `pubspec.yaml` version bumped to 0.38.1+40.

## Findings not safe to mark fixed without external verification
| Severity | Finding | Required evidence |
|---|---|---|
| P0 | Flutter SDK not available in build environment; analyzer/test compile status unknown | `flutter analyze`, `flutter test`, debug APK |
| P0 | Native Android/iOS scaffold absent | `flutter create` and review Android manifest/package IDs |
| P0 | Google Play purchase backend and Console SKUs absent | Validated purchase token, replay, refunds, license testers |
| P1 | Local SharedPreferences ledger lacks cross-device transactional guarantees | Server authoritative grants, recovery tests |
| P1 | Rewarded AdMob grants rely on client callback only | Device lifecycle and AdMob SSV |
| P1 | Python solver vs Dart runtime parity not demonstrated for all 1500 levels | Dart integration parity suite |
| P1 | 30 locale key parity is not translation quality | Native-language and RTL QA |
| P2 | Animation FPS on 11x11/12x12 boards not profiled | DevTools frame timings |

## Automated checks performed
- Python locale key parity, 30 files x 82 keys.
- 500 new levels replayed; 361 chain pairs.
- 11 Python solver unit tests.
- Source relative import, localization reference and Markdown link static checks.
- ZIP integrity. Dart/Flutter compilation NOT executed.
