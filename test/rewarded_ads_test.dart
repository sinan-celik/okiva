import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/services/rewarded_ads.dart';

void main() {
  test('unconfigured ad cannot grant a reward', () async {
    const ads = UnconfiguredRewardedAds();
    expect(ads.isReady, false);
    expect(await ads.showAndVerifyReward(), false);
  });
}
