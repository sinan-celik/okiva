import 'package:purchases_flutter/purchases_flutter.dart';

abstract interface class RevenueCatStore {
  Future<void> configure(String publicApiKey);
  Future<List<RevenueCatProduct>> getProducts(Set<String> productIds);
  Future<RevenueCatTransaction> purchase(String productId);
}

class RevenueCatProduct {
  const RevenueCatProduct(
    this.identifier,
    this.priceString, {
    this.price,
    this.currencyCode,
  });

  final String identifier;
  final String priceString;
  final double? price;
  final String? currencyCode;
}

class RevenueCatTransaction {
  const RevenueCatTransaction(this.identifier, this.productIdentifier);

  final String identifier;
  final String productIdentifier;
}

class PurchasesFlutterStore implements RevenueCatStore {
  final Map<String, StoreProduct> _products = {};

  @override
  Future<void> configure(String publicApiKey) async {
    await Purchases.configure(PurchasesConfiguration(publicApiKey));
  }

  @override
  Future<List<RevenueCatProduct>> getProducts(Set<String> productIds) async {
    final products = await Purchases.getProducts(
      productIds.toList(),
      productCategory: ProductCategory.nonSubscription,
    );
    _products
      ..clear()
      ..addEntries(
        products.map((product) => MapEntry(product.identifier, product)),
      );
    return [
      for (final product in products)
        RevenueCatProduct(
          product.identifier,
          product.priceString,
          price: product.price,
          currencyCode: product.currencyCode,
        ),
    ];
  }

  @override
  Future<RevenueCatTransaction> purchase(String productId) async {
    final product = _products[productId];
    if (product == null) {
      throw StateError('RevenueCat product is not available: $productId');
    }
    final result = await Purchases.purchase(
      PurchaseParams.storeProduct(product),
    );
    return RevenueCatTransaction(
      result.storeTransaction.transactionIdentifier,
      result.storeTransaction.productIdentifier,
    );
  }
}
