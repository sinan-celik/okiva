# v0.41.8+51 — Android release startup fix

**Date:** 25 December 2026  
**Package version:** `0.41.8+51`

## Issue and fix

The v0.41.7+50 release APK crashed during AndroidX Startup when WorkManager
created its Room `WorkDatabase`. The same installed app data worked with the
unminified debug build, isolating the failure to release shrinking. Room 2.2.5
kept the generated database class but did not keep its reflectively invoked
constructor. Added a narrow `-keepclassmembers` rule for constructors of Room
database classes in `android/app/proguard-rules.pro`.

The initial release build attempt also exhausted native memory: Gradle allowed
an 8 GB heap on a host with 7 GB RAM. `android/gradle.properties` now limits the
heap to 4 GB and metaspace to 2 GB.

## Validation

- Diagnostic v0.41.7+50 `flutter build apk --debug` — passed; that unminified
  app launched with existing app data on the connected Samsung SM A546E
  (Android 16 / API 36), confirming the crash was release-only.
- `flutter build apk --release --dart-define-from-file=config\ads.prod.json`
  — first attempt failed with a Gradle JVM native-memory allocation error;
  retried successfully with the 4 GB heap and a temporary JDK 17 selection.
  Flutter's prior global JDK selection was restored afterward.
- Installed the resulting release APK with `adb install -r` and launched it.
  Firebase initialization succeeded, `WM-WrkMgrInitializer` ran, and
  `com.fizosoft.okiva/.MainActivity` remained the top resumed activity. No
  fatal exception was logged. App data was not cleared.
- `git diff --check` and `python tool/static_quality.py` — passed.
- Dart analyzer and tests were not run; no Dart gameplay behavior changed.

The APK still uses the debug signing config and is not ready for Play
publication. Broader physical-device QA, production signing and store
validation remain open.
