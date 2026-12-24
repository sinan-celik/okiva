import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// Ad unit IDs are public identifiers, not secrets. Production IDs are
/// injected at build time; debug always uses Google's official test units.
abstract final class AdConfig {
  static const _android = String.fromEnvironment('ADMOB_ANDROID_REWARDED_ID');
  static const _ios = String.fromEnvironment('ADMOB_IOS_REWARDED_ID');
  static const _androidInterstitial = String.fromEnvironment(
    'ADMOB_ANDROID_INTERSTITIAL_ID',
  );
  static const _iosInterstitial = String.fromEnvironment(
    'ADMOB_IOS_INTERSTITIAL_ID',
  );
  static const _enabled = bool.fromEnvironment(
    'ADS_ENABLED',
    defaultValue: true,
  );
  static const androidTestRewarded = 'ca-app-pub-3940256099942544/5224354917';
  static const iosTestRewarded = 'ca-app-pub-3940256099942544/1712485313';
  static const androidTestInterstitial =
      'ca-app-pub-3940256099942544/1033173712';
  static const iosTestInterstitial = 'ca-app-pub-3940256099942544/4411468910';
  static bool get enabled => _enabled;
  static String? get rewardedUnitId {
    if (!enabled || kIsWeb) return null;
    if (Platform.isAndroid)
      return kDebugMode
          ? androidTestRewarded
          : (_android.isEmpty ? null : _android);
    if (Platform.isIOS)
      return kDebugMode ? iosTestRewarded : (_ios.isEmpty ? null : _ios);
    return null;
  }

  static String? get interstitialUnitId {
    if (!enabled || kIsWeb) return null;
    if (Platform.isAndroid) {
      return kDebugMode
          ? androidTestInterstitial
          : (_androidInterstitial.isEmpty ? null : _androidInterstitial);
    }
    if (Platform.isIOS) {
      return kDebugMode
          ? iosTestInterstitial
          : (_iosInterstitial.isEmpty ? null : _iosInterstitial);
    }
    return null;
  }
}
