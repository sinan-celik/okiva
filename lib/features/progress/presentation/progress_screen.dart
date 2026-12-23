import 'package:okiva/services/play_games/play_games_gateway.dart';
import 'package:okiva/core/config/game_config.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/palette.dart';
import '../../../core/theme/surfaces.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../game/presentation/game_screen.dart';
import '../../game/data/difficulty_repository.dart';
import '../data/progress_repository.dart';
import '../../helpers/domain/achievement_rewards.dart';
import '../../helpers/domain/help_card.dart';

class LevelsScreen extends StatelessWidget {
  const LevelsScreen({super.key});
  @override
  Widget build(BuildContext context) => const ProgressScreen(initialTab: 0);
}

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});
  @override
  Widget build(BuildContext context) => const ProgressScreen(initialTab: 1);
}

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key, this.initialTab = 0});
  final int initialTab;

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final ProgressRepository _repository = const ProgressRepository();
  late Future<ProgressSnapshot> _future;
  int _selectedTier = 0;
  late Future<Set<String>> _claimedRewards;
  bool _claiming = false;
  late final Future<Map<int, DifficultyRating>> _ratings =
      const DifficultyRepository().load();

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _future = _repository.load();
    _claimedRewards = AchievementRewards.claimedIds();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (PlayGamesConfig.available)
            IconButton(
              tooltip: AppLocalizations.of(context).achievements,
              icon: const Icon(Icons.login),
              onPressed: () async {
                final gateway = GooglePlayGamesGateway.instance;
                final ok = await gateway.signIn();
                if (!context.mounted) return;
                if (ok) {
                  final snapshot = await _repository.load();
                  await gateway.syncCompleted(snapshot.completedCount);
                  await gateway.showAchievements();
                }
              },
            ),
        ],
        title: Text(
          (GameConfig.adminEnabled ? '[DEV] ' : '') +
              (widget.initialTab == 0
                  ? AppLocalizations.of(context).levels
                  : AppLocalizations.of(context).achievements),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: FutureBuilder<ProgressSnapshot>(
        future: _future,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            if (snapshot.hasError)
              return Center(
                child: Text(
                  '${AppLocalizations.of(context).progressError}: ${snapshot.error}',
                ),
              );
            return const Center(child: CircularProgressIndicator());
          }
          final progress = snapshot.data!;
          return FutureBuilder<Map<int, DifficultyRating>>(
            future: _ratings,
            builder: (context, ratings) => widget.initialTab == 0
                ? _levels(progress, ratings.data ?? const {})
                : _achievements(progress),
          );
        },
      ),
    );
  }

  Widget _levels(
    ProgressSnapshot progress,
    Map<int, DifficultyRating> ratings,
  ) {
    final ids = List<int>.generate(GameConfig.levelCount, (i) => i + 1)
        .where(
          (id) =>
              _selectedTier == 0 || (ratings[id]?.tier ?? 1) == _selectedTier,
        )
        .toList(growable: false);
    final tierNames = [
      AppLocalizations.of(context).allTiers,
      '1 · ${AppLocalizations.of(context).tier1}',
      '2 · ${AppLocalizations.of(context).tier2}',
      '3 · ${AppLocalizations.of(context).tier3}',
      '4 · ${AppLocalizations.of(context).tier4}',
      '5 · ${AppLocalizations.of(context).tier5}',
    ];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
          child: Text(
            '${progress.completedCount} / ${GameConfig.levelCount} · ${AppLocalizations.of(context).levels}',
            style: TextStyle(
              color: Surfaces.ink(context),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        SizedBox(
          height: 52,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            separatorBuilder: (_, __) => const SizedBox(width: 6),
            itemCount: tierNames.length,
            itemBuilder: (context, index) => ChoiceChip(
              label: Text(tierNames[index]),
              selected: _selectedTier == index,
              onSelected: (_) => setState(() => _selectedTier = index),
            ),
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: ids.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 82,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              final id = ids[index];
              final unlocked =
                  GameConfig.adminEnabled || id <= progress.unlocked;
              final done = progress.completed.contains(id);
              return Material(
                color: done
                    ? const Color(0xFFD7F7EC)
                    : unlocked
                    ? Palette.lilac
                    : const Color(0xFFE6E9F1),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: unlocked
                      ? () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => GameScreen(initialLevel: id),
                            ),
                          );
                          if (!mounted) return;
                          setState(_reload);
                        }
                      : null,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        done
                            ? Icons.check_circle_rounded
                            : unlocked
                            ? Icons.play_circle_outline
                            : Icons.lock_outline,
                        size: 19,
                        color: unlocked ? Palette.violet : Palette.muted,
                      ),
                      Text(
                        '$id',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Palette.navy,
                        ),
                      ),
                      Text(
                        '●' * (ratings[id]?.tier ?? 1),
                        style: const TextStyle(
                          fontSize: 9,
                          color: Palette.violet,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  String _rewardCategory(String category) {
    final t = AppLocalizations.of(context);
    return switch (category) {
      'levels' => t.levels,
      'break' => t.achievementStoneBreaker,
      'rotate' => t.achievementArrowTurner,
      'combo' => t.achievementCombo,
      _ => category,
    };
  }

  String _rewardCard(HelpCard card) {
    final t = AppLocalizations.of(context);
    return switch (card) {
      HelpCard.hint => t.hint,
      HelpCard.eraser => t.eraser,
      HelpCard.pathClearer => t.clear,
    };
  }

  Future<void> _claimReward(
    RewardMilestone milestone,
    ProgressSnapshot snapshot,
  ) async {
    if (_claiming || GameConfig.adminEnabled) return;
    setState(() => _claiming = true);
    final ok = await AchievementRewards.claim(milestone, snapshot);
    if (!mounted) return;
    setState(() {
      _claiming = false;
      _reload();
    });
    if (ok) _showRewardCelebration(milestone);
  }

  Future<void> _showRewardCelebration(RewardMilestone reward) async {
    final label = AppLocalizations.of(context).rewardClaimed;
    final cardLabel = _rewardCard(reward.card);
    final reducedMotion = MediaQuery.of(context).disableAnimations;
    await showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: label,
      barrierColor: Colors.black54,
      transitionDuration: Duration(milliseconds: reducedMotion ? 0 : 280),
      pageBuilder: (dialogContext, _, __) => Center(
        child: Material(
          color: Surfaces.panel(dialogContext),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.emoji_events_rounded,
                  color: Palette.yellow,
                  size: 56,
                ),
                const SizedBox(height: 14),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Surfaces.ink(dialogContext),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '+${reward.amount} $cardLabel',
                  style: TextStyle(
                    fontSize: 18,
                    color: Surfaces.ink(dialogContext),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Icon(Icons.check_circle_outline_rounded),
                ),
              ],
            ),
          ),
        ),
      ),
      transitionBuilder: (_, animation, __, child) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.82, end: 1).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _rewardRow(
    RewardMilestone milestone,
    ProgressSnapshot snapshot,
    Set<String> claimed,
  ) {
    final progress = milestone.progress(snapshot);
    final eligible = progress >= milestone.target;
    final isClaimed = claimed.contains(milestone.id);
    final t = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Palette.lilac.withValues(alpha: 0.28),
            Surfaces.panel(context),
          ],
        ),
        border: Border.all(
          color: eligible ? Palette.yellow : Palette.lilac,
          width: eligible ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isClaimed ? Icons.verified_rounded : Icons.emoji_events_rounded,
                color: eligible ? Palette.yellow : Palette.aqua,
                size: 30,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${_rewardCategory(milestone.category)} · ${milestone.target}',
                  style: TextStyle(
                    color: Surfaces.ink(context),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            '+${milestone.amount} ${_rewardCard(milestone.card)}',
            style: TextStyle(color: Surfaces.muted(context)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: (progress / milestone.target).clamp(0.0, 1.0),
                  backgroundColor: Palette.lilac,
                  color: Palette.aqua,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${progress.clamp(0, milestone.target)}/${milestone.target}',
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed:
                    eligible &&
                        !isClaimed &&
                        !_claiming &&
                        !GameConfig.adminEnabled
                    ? () => _claimReward(milestone, snapshot)
                    : null,
                child: Text(isClaimed ? t.rewardClaimed : t.claimReward),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _achievements(ProgressSnapshot p) {
    final entries = <(String, String, int, int)>[
      (
        AppLocalizations.of(context).achievementFirst,
        AppLocalizations.of(context).achievementFirstDetail,
        p.completedCount,
        1,
      ),
      (
        AppLocalizations.of(context).achievementWarmup,
        AppLocalizations.of(context).achievementWarmupDetail,
        p.completedCount,
        25,
      ),
      (
        '50 · ${AppLocalizations.of(context).levels}',
        '50 · ${AppLocalizations.of(context).levels}',
        p.completedCount,
        50,
      ),
      (
        AppLocalizations.of(context).achievementMaster,
        AppLocalizations.of(context).achievementMasterDetail,
        p.completedCount,
        100,
      ),
      (
        '150 · ${AppLocalizations.of(context).levels}',
        '150 · ${AppLocalizations.of(context).levels}',
        p.completedCount,
        150,
      ),
      (
        AppLocalizations.of(context).achievementPersistent,
        AppLocalizations.of(context).achievementPersistentDetail,
        p.completedCount,
        250,
      ),
      (
        AppLocalizations.of(context).achievementFourHundred,
        AppLocalizations.of(context).achievementFourHundredDetail,
        p.completedCount,
        400,
      ),
      (
        AppLocalizations.of(context).achievementSixHundred,
        AppLocalizations.of(context).achievementSixHundredDetail,
        p.completedCount,
        600,
      ),
      (
        '750 · ${AppLocalizations.of(context).levels}',
        '750 · ${AppLocalizations.of(context).levels}',
        p.completedCount,
        750,
      ),
      (
        '900 · ${AppLocalizations.of(context).levels}',
        '900 · ${AppLocalizations.of(context).levels}',
        p.completedCount,
        900,
      ),
      (
        AppLocalizations.of(context).achievementMoves,
        AppLocalizations.of(context).achievementMovesDetail,
        p.moves,
        500,
      ),
      (
        AppLocalizations.of(context).achievementHints,
        AppLocalizations.of(context).achievementHintsDetail,
        p.hintsUsed,
        10,
      ),
      (
        AppLocalizations.of(context).achievementStoneBreaker,
        AppLocalizations.of(context).breakableTutorial,
        p.brokenLevels.length,
        1,
      ),
      (
        AppLocalizations.of(context).achievementArrowTurner,
        AppLocalizations.of(context).rotatingTutorial,
        p.rotatedLevels.length,
        3,
      ),
      (
        AppLocalizations.of(context).achievementCombo,
        '${AppLocalizations.of(context).breakableTutorial} ${AppLocalizations.of(context).rotatingTutorial}',
        p.comboLevels.length,
        2,
      ),
    ];
    return FutureBuilder<Set<String>>(
      future: _claimedRewards,
      builder: (context, claimSnapshot) {
        final claimed = claimSnapshot.data ?? const <String>{};
        final rewards = AchievementRewards.milestones;
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: rewards.length + entries.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index < rewards.length)
              return _rewardRow(rewards[index], p, claimed);
            final (title, description, value, target) =
                entries[index - rewards.length];
            final done = value >= target;
            return Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: Surfaces.panel(context),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(
                    done
                        ? Icons.emoji_events_rounded
                        : Icons.emoji_events_outlined,
                    color: done ? Palette.yellow : Palette.muted,
                    size: 34,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: Surfaces.ink(context),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          description,
                          style: TextStyle(
                            color: Surfaces.muted(context),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: (value / target).clamp(0.0, 1.0),
                          backgroundColor: Palette.lilac,
                          color: Palette.aqua,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '${value.clamp(0, target)}/$target',
                    style: TextStyle(
                      color: Surfaces.ink(context),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
