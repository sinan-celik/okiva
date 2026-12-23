import '../../helpers/domain/achievement_rewards.dart';
import '../../helpers/domain/economy_store.dart';
import '../../helpers/domain/help_card.dart';
import '../../../services/admob_rewarded_ads.dart';

/// The only entry point for granting Market currency.
abstract final class MarketGrants {
  static bool _adBusy = false;
  static HelpCard? cardFor(String id) {
    for (final card in HelpCard.values) {
      if (card.name == id) return card;
    }
    return null;
  }

  static Future<bool> grantOnce(
    String receiptId,
    HelpCard card,
    int count,
  ) async {
    if (receiptId.isEmpty || count <= 0 || count > 100) return false;
    // A receipt is an idempotency key. Claims and balance persist in one snapshot.
    for (var attempt = 0; attempt < 3; attempt++) {
      final saved = await EconomyStore.update((state) {
        if (state.claims.contains(receiptId)) return false;
        if (state.balance(card) + count > 999) return false;
        state.claims.add(receiptId);
        state.balances[card.name] = state.balance(card) + count;
        return true;
      });
      if (saved) {
        AchievementRewards.balanceRevision.value++;
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 60));
    }
    return false;
  }

  static Future<bool> rewarded(String id) async {
    final card = cardFor(id);
    if (card == null || _adBusy) return false;
    _adBusy = true;
    try {
      final ads = AdMobRewardedAds.instance;
      if (!ads.isReady) {
        ads.preload();
        return false;
      }
      if (!await ads.showAndVerifyReward()) return false;
      // Each SDK callback belongs to a single, consumed ad instance.
      final unique = DateTime.now().microsecondsSinceEpoch.toString();
      return await grantOnce('market_ad_$unique', card, 1);
    } finally {
      _adBusy = false;
    }
  }
}
