import '../../game/domain/puzzle.dart';
import 'help_inventory.dart';

enum HelpActionStatus { applied, noTarget, noBalance }

class HelpActionResult {
  const HelpActionResult(this.status, {this.targetId});
  final HelpActionStatus status;
  final int? targetId;
  bool get applied => status == HelpActionStatus.applied;
}

/// Game rules and card spending are coordinated outside the widget.
/// The UI owns animation, notifications and progress counters.
abstract final class HelpActionService {
  static Future<HelpActionResult> hint(
    PuzzleGame game,
    HelpInventory inventory,
  ) async {
    final target = HelpLogic.hint(game);
    if (target == null)
      return const HelpActionResult(HelpActionStatus.noTarget);
    if (!await inventory.consume(HelpCard.hint)) {
      return const HelpActionResult(HelpActionStatus.noBalance);
    }
    return HelpActionResult(HelpActionStatus.applied, targetId: target);
  }

  static Future<HelpActionResult> apply(
    PuzzleGame game,
    HelpInventory inventory,
    HelpCard card,
    int target,
  ) async {
    if (!game.remaining.containsKey(target)) {
      return const HelpActionResult(HelpActionStatus.noTarget);
    }
    if (card == HelpCard.pathClearer && game.firstBlocker(target) == null) {
      return const HelpActionResult(HelpActionStatus.noTarget);
    }
    if (card == HelpCard.hint) {
      return hint(game, inventory);
    }
    if (!await inventory.consume(card)) {
      return const HelpActionResult(HelpActionStatus.noBalance);
    }
    final removed = card == HelpCard.eraser
        ? HelpLogic.erase(game, target)
        : HelpLogic.clearPath(game, target) != null;
    return HelpActionResult(
      removed ? HelpActionStatus.applied : HelpActionStatus.noTarget,
      targetId: removed ? target : null,
    );
  }
}
