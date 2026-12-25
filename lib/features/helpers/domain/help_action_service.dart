import '../../game/domain/puzzle.dart';
import 'help_inventory.dart';

enum HelpActionStatus { applied, noTarget, noBalance }

typedef BeforeHelpRemoval = Future<void> Function(int arrowId);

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
    int target, {
    BeforeHelpRemoval? beforeRemove,
  }) async {
    if (!game.remaining.containsKey(target)) {
      return const HelpActionResult(HelpActionStatus.noTarget);
    }
    if (card == HelpCard.hint) {
      return hint(game, inventory);
    }
    final removalId = card == HelpCard.eraser
        ? target
        : game.firstBlocker(target);
    if (removalId == null) {
      return const HelpActionResult(HelpActionStatus.noTarget);
    }
    if (!await inventory.consume(card)) {
      return const HelpActionResult(HelpActionStatus.noBalance);
    }
    await beforeRemove?.call(removalId);
    final removed = HelpLogic.erase(game, removalId);
    return HelpActionResult(
      removed ? HelpActionStatus.applied : HelpActionStatus.noTarget,
      targetId: removed ? removalId : null,
    );
  }
}
