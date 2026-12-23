import 'puzzle.dart';

enum SolveStatus { solved, impossible, limitReached, unsupported }

class SolveResult {
  const SolveResult(this.status, this.actions, this.exploredStates);
  final SolveStatus status;

  /// Frozen arrows appear twice (thaw/remove). Breakable stone actions use
  /// negative values -(index + 1), twice (crack/destroy).
  /// Rotating an arrow repeats its positive ID before the final removal.
  final List<int> actions;
  final int exploredStates;
}

/// Offline bounded DFS with compact state keys and deterministic ordering.
/// This solver must never run in the Flutter frame/render loop.
class PuzzleSolver {
  const PuzzleSolver();

  SolveResult analyze(PuzzleLevel level, {int maxStates = 300000}) {
    if (level.pieces.length > 50 || level.breakableStones.length > 12) {
      return const SolveResult(SolveStatus.unsupported, [], 0);
    }
    if (maxStates < 1) {
      return const SolveResult(SolveStatus.limitReached, [], 0);
    }
    final game = PuzzleGame(level);
    final ids = game.remaining.keys.toList()..sort();
    final bits = <int, BigInt>{
      for (var i = 0; i < ids.length; i++) ids[i]: BigInt.one << i,
    };
    final seen = <(BigInt, BigInt, BigInt, BigInt)>{};
    final actions = <int>[];
    var exceeded = false;

    bool visit(
      BigInt present,
      BigInt thawed,
      BigInt damage,
      BigInt orientation,
    ) {
      if (game.isComplete) return true;
      final state = (present, thawed, damage, orientation);
      if (seen.contains(state)) return false;
      if (seen.length >= maxStates) {
        exceeded = true;
        return false;
      }
      seen.add(state);
      // Each breakable stone has two damage states before removal.
      for (var index = 0; index < level.breakableStones.length; index++) {
        final stone = level.breakableStones[index];
        if (!game.isBreakableIntact(stone)) continue;
        final alreadyCracked = game.crackedStones.contains(stone);
        game.hitBreakable(stone);
        actions.add(-(index + 1));
        final nextDamage =
            damage | (BigInt.one << (index * 2 + (alreadyCracked ? 1 : 0)));
        if (visit(present, thawed, nextDamage, orientation)) return true;
        actions.removeLast();
        if (alreadyCracked) {
          game.destroyedStones.remove(stone);
        } else {
          game.crackedStones.remove(stone);
        }
        if (exceeded) return false;
      }
      for (final id in ids) {
        final bit = bits[id]!;
        if ((present & bit) == BigInt.zero) continue;
        if (game.isFrozen(id)) {
          game.thaw(id);
          actions.add(id);
          if (visit(present, thawed | bit, damage, orientation)) return true;
          actions.removeLast();
          game.thawed.remove(id);
        } else if (!game.canMove(id) && game.canRotate(id)) {
          game.rotate(id);
          actions.add(id);
          if (visit(present, thawed, damage, orientation ^ bit)) return true;
          actions.removeLast();
          game.rotate(id); // Restore the original orientation on backtracking.
        } else if (game.canMove(id)) {
          final removedPieces = <int, ArrowPiece>{};
          final removedThawed = <int>{};
          final removedReversed = <int>{};
          var nextPresent = present;
          var nextThawed = thawed;
          var nextOrientation = orientation;
          for (final member in game.moveGroup(id)) {
            final piece = game.remaining.remove(member);
            if (piece == null) continue;
            removedPieces[member] = piece;
            final memberBit = bits[member]!;
            nextPresent &= ~memberBit;
            nextThawed &= ~memberBit;
            nextOrientation &= ~memberBit;
            if (game.thawed.remove(member)) removedThawed.add(member);
            if (game.reversedArrows.remove(member)) {
              removedReversed.add(member);
            }
          }
          actions.add(id);
          if (visit(nextPresent, nextThawed, damage, nextOrientation))
            return true;
          actions.removeLast();
          game.remaining.addAll(removedPieces);
          game.thawed.addAll(removedThawed);
          game.reversedArrows.addAll(removedReversed);
        }
        if (exceeded) return false;
      }
      return false;
    }

    final all = (BigInt.one << ids.length) - BigInt.one;
    final solved = visit(all, BigInt.zero, BigInt.zero, BigInt.zero);
    return SolveResult(
      solved
          ? SolveStatus.solved
          : exceeded
          ? SolveStatus.limitReached
          : SolveStatus.impossible,
      solved ? List<int>.unmodifiable(actions) : const [],
      seen.length,
    );
  }

  List<int>? solve(PuzzleLevel level, {int maxStates = 300000}) {
    final result = analyze(level, maxStates: maxStates);
    return result.status == SolveStatus.solved ? result.actions : null;
  }
}
