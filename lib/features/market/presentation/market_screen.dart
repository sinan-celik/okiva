import 'package:material_ui/material_ui.dart';

/// Market UI contract. The host must supply the authoritative EconomyStore
/// balances and refresh them after successful rewarded-ad or purchase grants.
/// This widget does not grant, persist or fabricate currency.
class MarketItem {
  const MarketItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.count,
    this.canPurchase = false,
  });
  final String id, title, description;
  final IconData icon;
  final int count;
  final bool canPurchase;
}

class MarketMilestone {
  const MarketMilestone({
    required this.title,
    required this.progress,
    required this.target,
    required this.rewardDescription,
  });
  final String title, rewardDescription;
  final int progress, target;
}

class MarketLabels {
  const MarketLabels({
    required this.title,
    required this.inventory,
    required this.earn,
    required this.watchAd,
    required this.buy,
    required this.achievements,
    required this.refillInfo,
    required this.unavailable,
    required this.processing,
    required this.grantFailed,
  });
  final String title,
      inventory,
      earn,
      watchAd,
      buy,
      achievements,
      refillInfo,
      unavailable,
      processing,
      grantFailed;
}

typedef MarketGrant = Future<bool> Function(String itemId);

class MarketScreen extends StatefulWidget {
  const MarketScreen({
    super.key,
    required this.labels,
    required this.items,
    required this.milestones,
    required this.onRefresh,
    this.onRewardedAd,
    this.onPurchase,
  });

  final MarketLabels labels;
  final List<MarketItem> items;
  final List<MarketMilestone> milestones;
  final Future<void> Function() onRefresh;

  /// Must return true only after the SDK confirms a valid rewarded grant.
  final MarketGrant? onRewardedAd;

  /// Must return true only after a verified, non-duplicated purchase grant.
  final MarketGrant? onPurchase;

  @override
  State<MarketScreen> createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  bool busy = false;

  Future<void> _claim(String id, MarketGrant? grant) async {
    if (busy || grant == null) return;
    setState(() => busy = true);
    bool ok = false;
    try {
      ok = await grant(id);
      if (ok) await widget.onRefresh();
    } catch (error, stackTrace) {
      debugPrint('Market grant failed: $error\n$stackTrace');
      ok = false;
    } finally {
      if (mounted) setState(() => busy = false);
    }
    if (mounted && !ok) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(widget.labels.grantFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.labels;
    return Scaffold(
      backgroundColor: const Color(0xFF111A3A),
      appBar: AppBar(
        title: Text(t.title),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF111A3A),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF5946C9), Color(0xFF147EC5)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.inventory,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [for (final item in widget.items) _balance(item)],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              t.earn,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            for (final item in widget.items)
              Card(
                color: const Color(0xFF222D57),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(item.icon, color: const Color(0xFFFFD56D)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              item.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.description,
                        style: const TextStyle(color: Color(0xFFD7DEF6)),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        children: [
                          FilledButton.icon(
                            onPressed: busy || widget.onRewardedAd == null
                                ? null
                                : () => _claim(item.id, widget.onRewardedAd),
                            icon: const Icon(Icons.ondemand_video),
                            label: Text(t.watchAd),
                          ),
                          OutlinedButton.icon(
                            onPressed:
                                busy ||
                                    !item.canPurchase ||
                                    widget.onPurchase == null
                                ? null
                                : () => _claim(item.id, widget.onPurchase),
                            icon: const Icon(Icons.shopping_bag_outlined),
                            label: Text(t.buy),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 18),
            Text(
              t.refillInfo,
              style: const TextStyle(color: Color(0xFFD7DEF6)),
            ),
            const SizedBox(height: 18),
            Text(
              t.achievements,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            for (final m in widget.milestones)
              Card(
                color: const Color(0xFF222D57),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      LinearProgressIndicator(
                        value: m.target <= 0
                            ? 0
                            : (m.progress / m.target)
                                  .clamp(0.0, 1.0)
                                  .toDouble(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${m.progress}/${m.target} • ${m.rewardDescription}',
                        style: const TextStyle(color: Color(0xFFD7DEF6)),
                      ),
                    ],
                  ),
                ),
              ),
            if (busy)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Center(
                  child: Semantics(
                    label: t.processing,
                    child: const CircularProgressIndicator(),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _balance(MarketItem item) => Container(
    constraints: const BoxConstraints(minWidth: 105),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0x55212A60),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      children: [
        Icon(item.icon, color: Colors.white),
        const SizedBox(height: 5),
        Text(
          '${item.count}',
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(item.title, style: const TextStyle(color: Colors.white)),
      ],
    ),
  );
}
