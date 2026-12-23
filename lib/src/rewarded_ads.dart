/// Production-safe boundary for the future AdMob rewarded integration.
/// No reward is granted until a real SDK reports earned reward.
abstract class RewardedAds {
  bool get isReady;
  Future<bool> showAndVerifyReward();
}

class UnconfiguredRewardedAds implements RewardedAds {
  const UnconfiguredRewardedAds();
  @override
  bool get isReady => false;
  @override
  Future<bool> showAndVerifyReward() async => false;
}
