import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  const right = ArrowPiece(1, 1, 1, 1, 0, 2);
  test('stone in exit ray blocks arrow', () {
    final game = PuzzleGame(const PuzzleLevel(1, 6, [right], stones: [(4, 1)]));
    expect(game.canMove(1), isFalse);
    expect(
      const PuzzleSolver().analyze(game.level).status,
      SolveStatus.impossible,
    );
  });
  test('stone behind or off ray does not block', () {
    expect(
      PuzzleGame(const PuzzleLevel(2, 6, [right], stones: [(0, 1)])).canMove(1),
      isTrue,
    );
    expect(
      PuzzleGame(const PuzzleLevel(3, 6, [right], stones: [(4, 2)])).canMove(1),
      isTrue,
    );
  });
  test('stone cannot overlap arrow or leave board', () {
    expect(
      () => PuzzleGame(const PuzzleLevel(4, 6, [right], stones: [(1, 1)])),
      throwsFormatException,
    );
    expect(
      () => PuzzleGame(const PuzzleLevel(5, 6, [right], stones: [(6, 1)])),
      throwsFormatException,
    );
  });
}
