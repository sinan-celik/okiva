import 'dart:async';

import 'package:flutter/widgets.dart';

import 'app/okiva_app.dart';
import 'services/admob_rewarded_ads.dart';
import 'services/app_telemetry.dart';
import 'features/market/data/market_purchases.dart';

Future<void> _startTelemetry() async {
  try {
    await AppTelemetry.instance.initialize();
    await AppTelemetry.instance.logAppStart();
  } catch (error, stackTrace) {
    debugPrint('Firebase telemetry initialization failed: $error\n$stackTrace');
  }
}

Future<void> _startMarketPurchases() async {
  try {
    await MarketPurchases.instance.start();
  } catch (error, stackTrace) {
    debugPrint('Market purchase initialization failed: $error\n$stackTrace');
  }
}

Future<void> _initializeRewardedAds() async {
  try {
    await AdMobRewardedAds.instance.initialize();
  } catch (error, stackTrace) {
    debugPrint('Rewarded ad initialization failed: $error\n$stackTrace');
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(_startTelemetry());
  unawaited(_startMarketPurchases());
  runApp(const OkivaApp());
  unawaited(_initializeRewardedAds());
}
