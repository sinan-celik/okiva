import 'package:shared_preferences/shared_preferences.dart';

class AdFrequencyPolicy {
  const AdFrequencyPolicy();

  static const instance = AdFrequencyPolicy();
  static const firstEligibleCompletion = 100;
  static const completionInterval = 5;
  static const fullScreenCooldown = Duration(minutes: 5);
  static const _lastInterstitialMilestoneKey =
      'admob_interstitial_last_milestone_v1';
  static const _lastFullScreenImpressionKey =
      'admob_fullscreen_last_impression_ms_v1';

  Future<bool> shouldShowInterstitial({
    required int completedLevelCount,
    required bool adReady,
    DateTime? now,
  }) async {
    if (completedLevelCount <= firstEligibleCompletion ||
        completedLevelCount % completionInterval != 0) {
      return false;
    }

    final preferences = await SharedPreferences.getInstance();
    final lastMilestone =
        preferences.getInt(_lastInterstitialMilestoneKey) ??
        firstEligibleCompletion;
    if (completedLevelCount <= lastMilestone) return false;
    await preferences.setInt(
      _lastInterstitialMilestoneKey,
      completedLevelCount,
    );

    if (!adReady) return false;
    final lastImpression = preferences.getInt(_lastFullScreenImpressionKey);
    if (lastImpression == null) return true;

    final currentTime = (now ?? DateTime.now()).millisecondsSinceEpoch;
    return currentTime - lastImpression >= fullScreenCooldown.inMilliseconds;
  }

  Future<void> recordFullScreenImpression({DateTime? at}) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(
      _lastFullScreenImpressionKey,
      (at ?? DateTime.now()).millisecondsSinceEpoch,
    );
  }
}
