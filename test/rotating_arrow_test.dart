import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  const p = ArrowPiece(1, 1, 1, 1, 0, 2);
  const level = PuzzleLevel(1, 6, [p], stones: [(4, 1)], rotatableArrows: [1]);
  test('rotation reverses exit without changing occupied cells', () {
    final game = PuzzleGame(level);
    expect(game.canMove(1), isFalse);
    final cells = game.remaining[1]!.cells.toSet();
    expect(game.rotate(1), isTrue);
    expect(game.remaining[1]!.cells.toSet(), cells);
    expect(game.canMove(1), isTrue);
    expect(game.remove(1), isTrue);
  });
  test('solver finds rotate then remove', () {
    final result = const PuzzleSolver().analyze(level);
    expect(result.status, SolveStatus.solved);
    expect(result.actions, [1, 1]);
  });
  test('rotation twice restores direction', () {
    final game = PuzzleGame(level);
    game.rotate(1);
    game.rotate(1);
    expect(game.remaining[1]!.dx, 1);
  });
}
