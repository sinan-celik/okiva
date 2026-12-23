import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  const piece = ArrowPiece(1, 1, 1, 1, 0, 2);
  const stone = (4, 1);
  const level = PuzzleLevel(1, 6, [piece], breakableStones: [stone]);
  test('two taps remove obstacle without consuming a life', () {
    final game = PuzzleGame(level);
    expect(game.canMove(1), isFalse);
    expect(game.hitBreakable(stone), isTrue);
    expect(game.canMove(1), isFalse);
    expect(game.hitBreakable(stone), isTrue);
    expect(game.canMove(1), isTrue);
    expect(game.remove(1), isTrue);
  });
  test('solver includes two break actions before removing arrow', () {
    final result = const PuzzleSolver().analyze(level);
    expect(result.status, SolveStatus.solved);
    expect(result.actions, [-1, -1, 1]);
  });
  test('permanent stone still cannot be broken', () {
    final game = PuzzleGame(const PuzzleLevel(2, 6, [piece], stones: [stone]));
    expect(game.hitBreakable(stone), isFalse);
    expect(game.canMove(1), isFalse);
  });
}
