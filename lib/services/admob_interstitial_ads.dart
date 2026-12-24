import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../core/config/ad_config.dart';
import 'ad_frequency_policy.dart';
import 'app_telemetry.dart';

class AdMobInterstitialAds {
  AdMobInterstitialAds._();

  static final instance = AdMobInterstitialAds._();

  InterstitialAd? _ad;
  bool _loading = false;
  bool _showing = false;

  void preload() {
    final id = AdConfig.interstitialUnitId;
    if (id == null || _loading || _showing || _ad != null) return;
    _loading = true;
    InterstitialAd.load(
      adUnitId: id,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _loading = false;
          _ad = ad;
        },
        onAdFailedToLoad: (error) {
          _loading = false;
          debugPrint('Interstitial ad load failed: ${error.message}');
        },
      ),
    );
  }

  Future<void> showAfterLevelCompletion(int completedLevelCount) async {
    final ad = _ad;
    final shouldShow = await AdFrequencyPolicy.instance.shouldShowInterstitial(
      completedLevelCount: completedLevelCount,
      adReady: ad != null && !_showing,
    );
    if (!shouldShow || ad == null || _showing) return;

    _ad = null;
    _showing = true;
    final dismissed = Completer<void>();
    var finished = false;
    void finish() {
      if (finished) return;
      finished = true;
      ad.dispose();
      _showing = false;
      if (!dismissed.isCompleted) dismissed.complete();
      preload();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdImpression: (_) {
        unawaited(AppTelemetry.instance.logInterstitialAdImpression());
        unawaited(_recordFullScreenImpression());
      },
      onAdDismissedFullScreenContent: (_) => finish(),
      onAdFailedToShowFullScreenContent: (_, error) {
        debugPrint('Interstitial ad failed to show: ${error.message}');
        finish();
      },
    );
    try {
      await ad.show();
    } catch (error, stackTrace) {
      debugPrint('Interstitial ad show failed: $error\n$stackTrace');
      finish();
    }
    await dismissed.future;
  }

  Future<void> _recordFullScreenImpression() async {
    try {
      await AdFrequencyPolicy.instance.recordFullScreenImpression();
    } catch (error, stackTrace) {
      debugPrint('Ad frequency persistence failed: $error\n$stackTrace');
    }
  }
}
