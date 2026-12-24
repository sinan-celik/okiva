import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/services/app_telemetry.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeTelemetryBackend implements TelemetryBackend {
  int initializeCount = 0;
  final collectionStates = <bool>[];
  final events = <(String, Map<String, Object>)>[];
  final userProperties = <(String, String?)>[];
  final purchases = <(String, String, int, double?, String?)>[];
  final errors = <Object>[];

  @override
  Future<void> initialize() async => initializeCount++;

  @override
  Future<void> setCollectionEnabled(bool enabled) async {
    collectionStates.add(enabled);
  }

  @override
  Future<void> logEvent(String name, Map<String, Object> parameters) async {
    events.add((name, parameters));
  }

  @override
  Future<void> logPurchase({
    required String productId,
    required String cardType,
    required int quantity,
    double? value,
    String? currency,
  }) async {
    purchases.add((productId, cardType, quantity, value, currency));
  }

  @override
  Future<void> setUserProperty(String name, String? value) async {
    userProperties.add((name, value));
  }

  @override
  Future<void> recordError(Object error, StackTrace stackTrace) async {
    errors.add(error);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('analytics and crash collection require explicit opt-in', () async {
    final backend = _FakeTelemetryBackend();
    final telemetry = AppTelemetry.forTesting(backend: backend, enabled: true);
    await telemetry.updateUserContext(appLanguage: 'zh_Hant', country: 'tw');
    await telemetry.initialize();

    expect(backend.collectionStates, [false]);
    await telemetry.logGameStart();
    expect(backend.events, isEmpty);
    expect(backend.userProperties, isEmpty);

    await telemetry.setConsent(true);
    expect(backend.collectionStates, [false, true]);
    expect(backend.userProperties, [
      ('app_language', 'zh_Hant'),
      ('country', 'TW'),
    ]);
    await telemetry.logGameStart();
    expect(backend.events.single.$1, 'game_start');

    await telemetry.setConsent(false);
    await telemetry.logGameStart();
    expect(backend.collectionStates, [false, true, false]);
    expect(backend.events, hasLength(1));
    expect(
      (await SharedPreferences.getInstance()).getBool(
        AppTelemetry.consentPreferenceKey,
      ),
      isFalse,
    );
  });

  test('level, purchase and rewarded-ad events have stable fields', () async {
    final backend = _FakeTelemetryBackend();
    final telemetry = AppTelemetry.forTesting(backend: backend, enabled: true);
    await telemetry.initialize();
    await telemetry.setConsent(true);

    await telemetry.logAppStart();
    await telemetry.logLevelStart(120);
    await telemetry.logRewardedAdImpression();
    await telemetry.logInterstitialAdImpression();
    await telemetry.logRewardedAdEarned(
      rewardType: 'helper_card',
      rewardAmount: 1,
    );
    await telemetry.logPurchase(
      productId: 'okiva_hint_5',
      cardType: 'hint',
      quantity: 5,
      value: 1.99,
      currency: 'USD',
    );

    expect(backend.events.map((event) => event.$1), [
      'app_start',
      'level_start',
      'ad_impression',
      'ad_impression',
      'rewarded_ad_earned',
    ]);
    expect(backend.events[1].$2, {'level_id': 120});
    expect(backend.events[2].$2, {
      'ad_format': 'rewarded',
      'ad_platform': 'admob',
    });
    expect(backend.events[3].$2, {
      'ad_format': 'interstitial',
      'ad_platform': 'admob',
    });
    expect(backend.events[4].$2, {
      'reward_type': 'helper_card',
      'reward_amount': 1,
    });
    expect(backend.purchases, [('okiva_hint_5', 'hint', 5, 1.99, 'USD')]);
  });

  test('Firebase-disabled builds never initialize or send events', () async {
    final backend = _FakeTelemetryBackend();
    final telemetry = AppTelemetry.forTesting(backend: backend, enabled: false);

    await telemetry.initialize();
    await telemetry.setConsent(true);
    await telemetry.logAppStart();

    expect(backend.initializeCount, 0);
    expect(backend.collectionStates, isEmpty);
    expect(backend.events, isEmpty);
  });
}
