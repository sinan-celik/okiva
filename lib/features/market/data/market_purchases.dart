import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../helpers/domain/help_card.dart';
import '../../../services/app_telemetry.dart';
import 'market_grants.dart';
import '../../helpers/domain/economy_store.dart';
import 'revenuecat_store.dart';

/// RevenueCat is the store boundary. Consumable grants are deduplicated by the
/// store transaction ID in the local economy ledger.
class MarketPurchases {
  MarketPurchases._(this._store, this._apiKey, this._supportsPlatform);

  @visibleForTesting
  MarketPurchases.forTesting({
    required RevenueCatStore store,
    required String apiKey,
    bool Function()? supportsPlatform,
  }) : this._(store, apiKey, supportsPlatform ?? _supportsAndroid);

  static final instance = MarketPurchases._(
    PurchasesFlutterStore(),
    const String.fromEnvironment('REVENUECAT_ANDROID_API_KEY'),
    _supportsAndroid,
  );

  static bool _supportsAndroid() => !kIsWeb && Platform.isAndroid;

  static const productCards = <String, HelpCard>{
    'okiva_hint_5': HelpCard.hint,
    'okiva_eraser_5': HelpCard.eraser,
    'okiva_path_clearer_5': HelpCard.pathClearer,
  };
  static const productCount = 5;
  static const maxCardBalance = 999;

  final RevenueCatStore _store;
  final String _apiKey;
  final bool Function() _supportsPlatform;
  final Map<String, RevenueCatProduct> _products = {};
  final ValueNotifier<int> revision = ValueNotifier<int>(0);
  bool _configured = false;
  bool _starting = false;
  bool _buying = false;
  bool get enabled => _configured && _products.isNotEmpty;

  Future<void> start() async {
    if (_starting ||
        !_supportsPlatform() ||
        _apiKey.trim().isEmpty ||
        (kReleaseMode && _apiKey.startsWith('test_')) ||
        (_configured && _products.length == productCards.length))
      return;
    _starting = true;
    try {
      if (!_configured) {
        await _store.configure(_apiKey.trim());
        _configured = true;
      }
      final products = await _store.getProducts(productCards.keys.toSet());
      _products
        ..clear()
        ..addEntries(
          products
              .where((product) => productCards.containsKey(product.identifier))
              .map((product) => MapEntry(product.identifier, product)),
        );
      revision.value++;
    } catch (error, stackTrace) {
      debugPrint(
        'RevenueCat market initialization failed: $error\n$stackTrace',
      );
    } finally {
      _starting = false;
    }
  }

  String? priceFor(HelpCard card) {
    for (final entry in _products.entries) {
      if (productCards[entry.key] == card) return entry.value.priceString;
    }
    return null;
  }

  bool canPurchase(HelpCard card, {required int currentBalance}) =>
      enabled &&
      currentBalance + productCount <= maxCardBalance &&
      _products.entries.any((entry) => productCards[entry.key] == card);

  String? _productIdFor(HelpCard card) {
    for (final entry in productCards.entries) {
      if (entry.value == card) return entry.key;
    }
    return null;
  }

  Future<bool> buy(String cardId) async {
    if (!enabled || _buying) return false;
    final card = MarketGrants.cardFor(cardId);
    if (card == null) return false;
    final productId = _productIdFor(card);
    if (productId == null || !_products.containsKey(productId)) return false;

    _buying = true;
    try {
      final economy = await EconomyStore.load();
      if (economy.balance(card) + productCount > maxCardBalance) {
        debugPrint('RevenueCat purchase blocked: helper-card balance is full.');
        return false;
      }

      final transaction = await _store.purchase(productId);
      if (transaction.productIdentifier != productId ||
          transaction.identifier.trim().isEmpty) {
        debugPrint('RevenueCat returned an invalid consumable transaction.');
        return false;
      }
      final receiptKey = 'revenuecat_${transaction.identifier}';
      final granted = await MarketGrants.grantOnce(
        receiptKey,
        card,
        productCount,
      );
      final alreadyGranted =
          !granted && (await EconomyStore.load()).claims.contains(receiptKey);
      if (!granted && !alreadyGranted) {
        debugPrint(
          'RevenueCat transaction was purchased but the local grant failed.',
        );
        return false;
      }
      if (granted) {
        final product = _products[productId]!;
        unawaited(
          AppTelemetry.instance.logPurchase(
            productId: productId,
            cardType: card.name,
            quantity: productCount,
            value: product.price,
            currency: product.currencyCode,
          ),
        );
      }
      revision.value++;
      return true;
    } on PlatformException catch (error, stackTrace) {
      if (PurchasesErrorHelper.getErrorCode(error) !=
          PurchasesErrorCode.purchaseCancelledError) {
        debugPrint('RevenueCat purchase failed: $error\n$stackTrace');
      }
      return false;
    } catch (error, stackTrace) {
      debugPrint('RevenueCat purchase/grant failed: $error\n$stackTrace');
      return false;
    } finally {
      _buying = false;
    }
  }
}
