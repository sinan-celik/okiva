import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart';

import 'app_telemetry.dart';
import 'ad_frequency_policy.dart';
import '../core/config/ad_config.dart';
import 'admob_interstitial_ads.dart';
import 'rewarded_ads.dart';

/// Loads at most one ad, never grants rewards on close or load alone.
/// Production remains disabled until a real ad unit ID is provided.
class AdMobRewardedAds implements RewardedAds {
  AdMobRewardedAds._();
  static final instance = AdMobRewardedAds._();
  RewardedAd? _ad;
  bool _loading = false;
  bool _showing = false;

  Future<void> initialize() async {
    if (AdConfig.rewardedUnitId == null &&
        AdConfig.interstitialUnitId == null) {
      return;
    }
    await MobileAds.instance.initialize();
    if (AdConfig.rewardedUnitId != null) preload();
    if (AdConfig.interstitialUnitId != null) {
      AdMobInterstitialAds.instance.preload();
    }
  }

  @override
  bool get isReady => _ad != null && !_showing;

  void preload() {
    final id = AdConfig.rewardedUnitId;
    if (id == null || _loading || _showing || _ad != null) return;
    _loading = true;
    RewardedAd.load(
      adUnitId: id,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _loading = false;
          _ad = ad;
        },
        onAdFailedToLoad: (error) {
          _loading = false;
          debugPrint('Rewarded ad load failed: ${error.message}');
        },
      ),
    );
  }

  @override
  Future<bool> showAndVerifyReward() async {
    if (_showing || _ad == null) return false;
    _showing = true;
    final ad = _ad!;
    _ad = null;
    final result = Completer<bool>();
    var earned = false;
    var finished = false;
    void finish() {
      if (finished) return;
      finished = true;
      ad.dispose();
      _showing = false;
      if (!result.isCompleted) result.complete(earned);
      preload();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdImpression: (_) {
        unawaited(AppTelemetry.instance.logRewardedAdImpression());
        unawaited(_recordFullScreenImpression());
      },
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        debugPrint('Rewarded ad failed to show: ${error.message}');
        finish();
      },
    );
    try {
      await ad.show(
        onUserEarnedReward: (_, reward) {
          earned = true;
          unawaited(
            AppTelemetry.instance.logRewardedAdEarned(
              rewardType: reward.type,
              rewardAmount: reward.amount.toInt(),
            ),
          );
        },
      );
    } catch (error, stackTrace) {
      debugPrint('Rewarded ad show failed: $error\n$stackTrace');
      finish();
    }
    return result.future;
  }

  Future<void> _recordFullScreenImpression() async {
    try {
      await AdFrequencyPolicy.instance.recordFullScreenImpression();
    } catch (error, stackTrace) {
      debugPrint('Ad frequency persistence failed: $error\n$stackTrace');
    }
  }
}
