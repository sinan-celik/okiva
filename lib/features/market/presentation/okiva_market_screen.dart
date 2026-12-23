import 'package:material_ui/material_ui.dart';

import '../../../core/localization/generated/app_localizations.dart';
import '../../helpers/domain/help_inventory.dart';
import '../../helpers/domain/achievement_rewards.dart';
import '../../progress/data/progress_repository.dart';
import 'market_screen.dart';
import '../data/market_grants.dart';
import '../data/market_purchases.dart';

class OkivaMarketScreen extends StatefulWidget {
  const OkivaMarketScreen({super.key});
  @override
  State<OkivaMarketScreen> createState() => _OkivaMarketScreenState();
}

class _OkivaMarketScreenState extends State<OkivaMarketScreen> {
  late Future<(HelpInventory, ProgressSnapshot)> _data;
  @override
  void initState() {
    super.initState();
    _reload();
    AchievementRewards.balanceRevision.addListener(_reload);
    MarketPurchases.instance.revision.addListener(_reload);
  }

  void _reload() {
    if (mounted)
      setState(() {
        _data =
            Future.wait<dynamic>([
              HelpInventory.load(),
              const ProgressRepository().load(),
            ]).then(
              (values) =>
                  (values[0] as HelpInventory, values[1] as ProgressSnapshot),
            );
      });
  }

  @override
  void dispose() {
    AchievementRewards.balanceRevision.removeListener(_reload);
    MarketPurchases.instance.revision.removeListener(_reload);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return FutureBuilder<(HelpInventory, ProgressSnapshot)>(
      future: _data,
      builder: (context, snapshot) {
        if (snapshot.hasError)
          return Scaffold(
            appBar: AppBar(title: Text(t.marketTitle)),
            body: Center(child: Text('${t.progressError}: ${snapshot.error}')),
          );
        if (!snapshot.hasData)
          return Scaffold(
            appBar: AppBar(title: Text(t.marketTitle)),
            body: const Center(child: CircularProgressIndicator()),
          );
        final (inventory, progress) = snapshot.data!;
        String name(HelpCard card) => switch (card) {
          HelpCard.hint => t.hint,
          HelpCard.eraser => t.eraser,
          HelpCard.pathClearer => t.clear,
        };
        final items = [
          for (final card in HelpCard.values)
            MarketItem(
              id: card.name,
              title: name(card),
              description:
                  MarketPurchases.instance.priceFor(card) ??
                  t.marketUnavailable,
              icon: switch (card) {
                HelpCard.hint => Icons.lightbulb,
                HelpCard.eraser => Icons.auto_fix_high,
                HelpCard.pathClearer => Icons.cleaning_services,
              },
              count: inventory.count(card),
              canPurchase: MarketPurchases.instance.canPurchase(
                card,
                currentBalance: inventory.count(card),
              ),
            ),
        ];
        final milestones = [
          for (final m in AchievementRewards.milestones)
            MarketMilestone(
              title:
                  '${m.category == 'levels'
                      ? t.levels
                      : m.category == 'break'
                      ? t.achievementStoneBreaker
                      : m.category == 'rotate'
                      ? t.achievementArrowTurner
                      : t.achievementCombo} • ${m.target}',
              progress: m.progress(progress),
              target: m.target,
              rewardDescription: '+${m.amount} ${name(m.card)}',
            ),
        ];
        return MarketScreen(
          labels: MarketLabels(
            title: t.marketTitle,
            inventory: t.marketInventory,
            earn: t.marketEarn,
            watchAd: t.watchAd,
            buy: t.marketBuy,
            achievements: t.achievements,
            refillInfo: t.marketRefill,
            unavailable: t.marketUnavailable,
            processing: t.marketEarn,
            grantFailed: t.marketUnavailable,
          ),
          items: items,
          milestones: milestones,
          onRefresh: () async => _reload(),
          onRewardedAd: MarketGrants.rewarded,
          onPurchase: MarketPurchases.instance.enabled
              ? MarketPurchases.instance.buy
              : null,
        );
      },
    );
  }
}
