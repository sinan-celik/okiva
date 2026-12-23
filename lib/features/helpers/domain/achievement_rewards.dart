import 'package:flutter/foundation.dart';

import '../../progress/data/progress_repository.dart';
import 'help_card.dart';
import 'economy_store.dart';
import '../../../core/config/game_config.dart';

/// A deterministic reward ledger. Claims are the source of truth, not a
/// separate balance increment, so replaying or restarting cannot mint cards.
class RewardMilestone {
  const RewardMilestone(
    this.id,
    this.category,
    this.target,
    this.card,
    this.amount,
  );
  final String id, category;
  final int target, amount;
  final HelpCard card;
  int progress(ProgressSnapshot snapshot) => switch (category) {
    'levels' => snapshot.completedCount,
    'break' => snapshot.brokenLevels.length,
    'rotate' => snapshot.rotatedLevels.length,
    'combo' => snapshot.comboLevels.length,
    _ => 0,
  };
}

abstract final class AchievementRewards {
  static final ValueNotifier<int> balanceRevision = ValueNotifier<int>(0);
  static const claimKey = 'achievement_reward_claims_v1';
  static const milestones = <RewardMilestone>[
    RewardMilestone('levels_10', 'levels', 10, HelpCard.hint, 1),
    RewardMilestone('levels_25', 'levels', 25, HelpCard.eraser, 1),
    RewardMilestone('levels_100', 'levels', 100, HelpCard.pathClearer, 1),
    RewardMilestone('levels_250', 'levels', 250, HelpCard.hint, 2),
    RewardMilestone('levels_500', 'levels', 500, HelpCard.eraser, 2),
    RewardMilestone('levels_1000', 'levels', 1000, HelpCard.pathClearer, 3),
    RewardMilestone('levels_1250', 'levels', 1250, HelpCard.hint, 3),
    RewardMilestone('levels_1500', 'levels', 1500, HelpCard.pathClearer, 3),
    RewardMilestone('break_1', 'break', 1, HelpCard.hint, 1),
    RewardMilestone('break_3', 'break', 3, HelpCard.eraser, 1),
    RewardMilestone('break_10', 'break', 10, HelpCard.hint, 2),
    RewardMilestone('break_25', 'break', 25, HelpCard.pathClearer, 2),
    RewardMilestone('rotate_1', 'rotate', 1, HelpCard.hint, 1),
    RewardMilestone('rotate_3', 'rotate', 3, HelpCard.pathClearer, 1),
    RewardMilestone('rotate_10', 'rotate', 10, HelpCard.eraser, 2),
    RewardMilestone('rotate_25', 'rotate', 25, HelpCard.pathClearer, 2),
    RewardMilestone('combo_1', 'combo', 1, HelpCard.eraser, 1),
    RewardMilestone('combo_2', 'combo', 2, HelpCard.pathClearer, 1),
    RewardMilestone('combo_5', 'combo', 5, HelpCard.eraser, 2),
    RewardMilestone('combo_10', 'combo', 10, HelpCard.pathClearer, 3),
  ];

  static Future<Set<String>> claimedIds() async =>
      (await EconomyStore.load()).claims;

  static int totalGranted(HelpCard card, Set<String> claimed) {
    return milestones
        .where((m) => m.card == card && claimed.contains(m.id))
        .fold<int>(0, (total, m) => total + m.amount);
  }

  static Future<bool> claim(
    RewardMilestone milestone,
    ProgressSnapshot snapshot,
  ) async {
    if (GameConfig.adminEnabled ||
        milestone.progress(snapshot) < milestone.target ||
        !milestones.any((m) => identical(m, milestone)))
      return false;
    final saved = await EconomyStore.update(
      (state) => state.claims.add(milestone.id),
    );
    if (saved) balanceRevision.value++;
    return saved;
  }
}
