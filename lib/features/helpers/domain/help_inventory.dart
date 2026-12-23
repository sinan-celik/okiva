import '../../game/domain/puzzle.dart';
import 'help_card.dart';
import 'achievement_rewards.dart';
import 'economy_store.dart';
export 'help_card.dart';

class HelpInventory {
  HelpInventory._(this._counts);
  final Map<HelpCard, int> _counts;

  static Future<HelpInventory> load() async {
    final state = await EconomyStore.load();
    return HelpInventory._({
      for (final card in HelpCard.values)
        card:
            state.balance(card) +
            (AchievementRewards.totalGranted(card, state.claims) -
                    state.used(card))
                .clamp(0, 999)
                .toInt(),
    });
  }

  int count(HelpCard card) => _counts[card] ?? 0;

  Future<bool> consume(HelpCard card) async {
    final saved = await EconomyStore.update((state) {
      final base = state.balance(card);
      final bonus =
          AchievementRewards.totalGranted(card, state.claims) -
          state.used(card);
      if (base + bonus <= 0) return false;
      if (base > 0) {
        state.balances[card.name] = base - 1;
      } else {
        state.spent[card.name] = state.used(card) + 1;
      }
      return true;
    });
    if (saved) _counts[card] = (await HelpInventory.load()).count(card);
    return saved;
  }
}

abstract final class HelpLogic {
  static int? hint(PuzzleGame game) => game.firstMovable();
  static bool erase(PuzzleGame game, int id) => game.forceRemove(id);
  static int? clearPath(PuzzleGame game, int id) {
    final blocker = game.firstBlocker(id);
    if (blocker == null || !game.forceRemove(blocker)) return null;
    return blocker;
  }
}
