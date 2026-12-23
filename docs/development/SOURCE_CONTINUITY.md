# Source continuity and recovery

Current package metadata: `0.40.0+42` in `pubspec.yaml`.
Package ID: `com.fizosoft.okiva`. Level count: 1,500. Locales: 30.

The current source workspace does not contain a release ZIP and has no `.git`
metadata or configured remote. The owner plans to publish to GitHub after this
audit; do not claim a backup, tag or remote exists until created and verified.

After each release, save the entire ZIP to an external persistent repository (GitHub/GitLab private Git repository, or OneDrive), tag the version, and retain a checksum. Sandbox files and conversation links are not guaranteed permanent storage. Do not assume the next execution environment can open previous files.

To validate locally, use the complete command list in
[CURRENT_STATUS.md](CURRENT_STATUS.md), including the all-level solver check.

Android debug build, 68 Flutter tests and chain-asset Dart replay are verified
in the current workspace. RevenueCat is integrated but no project key or live
products are configured. Still pending: purchase test-track/device checks,
navigation and reward-claim smoke tests, AdMob lifecycle/consent, physical
performance checks, localization review, and durable consumable recovery.
