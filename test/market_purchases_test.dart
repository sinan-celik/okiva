import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/helpers/domain/economy_store.dart';
import 'package:okiva/features/helpers/domain/help_card.dart';
import 'package:okiva/features/market/data/market_purchases.dart';
import 'package:okiva/features/market/data/revenuecat_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeRevenueCatStore implements RevenueCatStore {
  bool configured = false;
  int purchaseCalls = 0;
  String transactionProductId = 'okiva_hint_5';
  String transactionId = 'transaction-123';
  List<RevenueCatProduct> products = const [
    RevenueCatProduct('okiva_hint_5', r'$0.99'),
  ];

  @override
  Future<void> configure(String publicApiKey) async {
    configured = publicApiKey.isNotEmpty;
  }

  @override
  Future<List<RevenueCatProduct>> getProducts(Set<String> productIds) async =>
      products;

  @override
  Future<RevenueCatTransaction> purchase(String productId) async {
    purchaseCalls++;
    return RevenueCatTransaction(transactionId, transactionProductId);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('missing RevenueCat key leaves purchases disabled', () async {
    final store = _FakeRevenueCatStore();
    final purchases = MarketPurchases.forTesting(
      store: store,
      apiKey: '',
      supportsPlatform: () => true,
    );

    await purchases.start();

    expect(purchases.enabled, isFalse);
    expect(store.configured, isFalse);
    expect(await purchases.buy('hint'), isFalse);
    expect(store.purchaseCalls, 0);
  });

  test('only configured RevenueCat products are purchasable', () async {
    final purchases = MarketPurchases.forTesting(
      store: _FakeRevenueCatStore(),
      apiKey: 'public-sdk-key',
      supportsPlatform: () => true,
    );

    await purchases.start();

    expect(purchases.priceFor(HelpCard.hint), r'$0.99');
    expect(purchases.canPurchase(HelpCard.hint, currentBalance: 3), isTrue);
    expect(purchases.canPurchase(HelpCard.eraser, currentBalance: 3), isFalse);
  });

  test(
    'configured products are disabled when the card balance is full',
    () async {
      final purchases = MarketPurchases.forTesting(
        store: _FakeRevenueCatStore(),
        apiKey: 'public-sdk-key',
        supportsPlatform: () => true,
      );
      await purchases.start();

      expect(purchases.canPurchase(HelpCard.hint, currentBalance: 994), isTrue);
      expect(
        purchases.canPurchase(HelpCard.hint, currentBalance: 995),
        isFalse,
      );
    },
  );

  test('success is returned only after a deduplicated card grant', () async {
    final store = _FakeRevenueCatStore();
    final purchases = MarketPurchases.forTesting(
      store: store,
      apiKey: 'public-sdk-key',
      supportsPlatform: () => true,
    );
    await purchases.start();

    expect(await purchases.buy('hint'), isTrue);
    expect(await purchases.buy('hint'), isTrue);
    expect((await EconomyStore.load()).balance(HelpCard.hint), 8);
    expect(
      (await EconomyStore.load()).claims,
      contains('revenuecat_transaction-123'),
    );
    expect(store.purchaseCalls, 2);
  });

  test('a mismatched transaction cannot mint cards', () async {
    final store = _FakeRevenueCatStore()
      ..transactionProductId = 'okiva_eraser_5';
    final purchases = MarketPurchases.forTesting(
      store: store,
      apiKey: 'public-sdk-key',
      supportsPlatform: () => true,
    );
    await purchases.start();

    expect(await purchases.buy('hint'), isFalse);
    expect((await EconomyStore.load()).balance(HelpCard.hint), 3);
  });

  test(
    'purchase is blocked when the local card balance is at capacity',
    () async {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(
        EconomyStore.key,
        EconomySnapshot(
          {for (final card in HelpCard.values) card.name: 999},
          <String>{},
          {for (final card in HelpCard.values) card.name: 0},
        ).encode(),
      );
      final store = _FakeRevenueCatStore();
      final purchases = MarketPurchases.forTesting(
        store: store,
        apiKey: 'public-sdk-key',
        supportsPlatform: () => true,
      );
      await purchases.start();

      expect(await purchases.buy('hint'), isFalse);
      expect(store.purchaseCalls, 0);
    },
  );
}
