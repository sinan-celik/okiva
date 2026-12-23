import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/helpers/domain/help_inventory.dart';

void main() {
  test('free arrow can exit', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [ArrowPiece(1, 1, 1, 1, 0, 3)]),
    );
    expect(game.canMove(1), true);
    expect(game.remove(1), true);
    expect(game.isComplete, true);
  });

  test('blocking arrow prevents movement until removed', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [
        ArrowPiece(1, 0, 2, 1, 0, 2),
        ArrowPiece(2, 3, 1, 0, 1, 3),
      ]),
    );
    expect(game.canMove(1), false);
    expect(game.canMove(2), true);
    expect(game.remove(2), true);
    expect(game.canMove(1), true);
  });

  test('hint points to an available arrow without removing it', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [ArrowPiece(1, 1, 1, 1, 0, 3)]),
    );
    expect(HelpLogic.hint(game), 1);
    expect(game.remaining.length, 1);
  });

  test('eraser removes a blocked arrow', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [
        ArrowPiece(1, 0, 2, 1, 0, 2),
        ArrowPiece(2, 3, 1, 0, 1, 3),
      ]),
    );
    expect(HelpLogic.erase(game, 1), true);
    expect(game.remaining.containsKey(1), false);
  });

  test('path clearer removes a blocking piece', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [
        ArrowPiece(1, 0, 2, 1, 0, 2),
        ArrowPiece(2, 3, 1, 0, 1, 3),
      ]),
    );
    expect(HelpLogic.clearPath(game, 1), 2);
    expect(game.canMove(1), true);
  });

  test('overlapping diagonal geometry is rejected', () {
    expect(
      () => PuzzleGame(
        const PuzzleLevel(1, 6, [
          ArrowPiece(1, 0, 0, 1, 1, 3),
          ArrowPiece(2, 1, 2, 1, -1, 3),
        ]),
      ),
      throwsFormatException,
    );
  });
}
