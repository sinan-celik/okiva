/// Vendor-independent contracts. No payments or rewards are simulated.
/// Production adapters require verified SDK callbacks and store configuration.
enum PurchaseOutcome { purchased, cancelled, unavailable, failed }

abstract class PurchaseGateway {
  Future<bool> get isConfigured;
  Future<PurchaseOutcome> buy(String productId);
  Future<bool> restoreEntitlement(String entitlementId);
}

class DisabledPurchaseGateway implements PurchaseGateway {
  const DisabledPurchaseGateway();
  @override
  Future<bool> get isConfigured async => false;
  @override
  Future<PurchaseOutcome> buy(String productId) async =>
      PurchaseOutcome.unavailable;
  @override
  Future<bool> restoreEntitlement(String entitlementId) async => false;
}

/// No reward is granted until the ad SDK confirms user-earned reward.
abstract class RewardGrant {
  Future<bool> verifyAndGrant(String requestId, int hearts);
}

class DisabledRewardGrant implements RewardGrant {
  const DisabledRewardGrant();
  @override
  Future<bool> verifyAndGrant(String requestId, int hearts) async => false;
}

abstract final class StoreCatalog {
  static const String removeInterstitials = 'okiva_remove_interstitials';
  static const String starterHelpers = 'okiva_starter_helpers';
  static const String helperBundle = 'okiva_helper_bundle';
  static const String largeHelperBundle = 'okiva_large_helper_bundle';
  static const String adFreeEntitlement = 'no_interstitial_ads';
}
