import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/services/ad_frequency_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'interstitials begin after 100 completions and recur every five',
    () async {
      const policy = AdFrequencyPolicy();

      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 100,
          adReady: true,
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 104,
          adReady: true,
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 105,
          adReady: true,
        ),
        isTrue,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 105,
          adReady: true,
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 110,
          adReady: true,
        ),
        isTrue,
      );
    },
  );

  test(
    'no fill consumes that completion milestone without retrying it',
    () async {
      const policy = AdFrequencyPolicy();

      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 105,
          adReady: false,
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 105,
          adReady: true,
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 110,
          adReady: true,
        ),
        isTrue,
      );
    },
  );

  test(
    'rewarded and interstitial impressions share the five-minute cooldown',
    () async {
      const policy = AdFrequencyPolicy();
      final impressionAt = DateTime.utc(2026, 12, 24, 12);
      await policy.recordFullScreenImpression(at: impressionAt);

      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 105,
          adReady: true,
          now: impressionAt.add(const Duration(minutes: 4, seconds: 59)),
        ),
        isFalse,
      );
      expect(
        await policy.shouldShowInterstitial(
          completedLevelCount: 110,
          adReady: true,
          now: impressionAt.add(const Duration(minutes: 5)),
        ),
        isTrue,
      );
    },
  );
}
