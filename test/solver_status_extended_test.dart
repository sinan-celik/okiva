import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  test('frozen arrow requires two actions', () {
    const level = PuzzleLevel(
      1,
      6,
      [ArrowPiece(1, 0, 0, 1, 0, 2)],
      frozenArrows: [1],
    );
    final result = const PuzzleSolver().analyze(level);
    expect(result.status, SolveStatus.solved);
    expect(result.actions, [1, 1]);
  });
  test('budget exhaustion is not impossible', () {
    const level = PuzzleLevel(1, 6, [ArrowPiece(1, 0, 0, 1, 0, 2)]);
    expect(
      const PuzzleSolver().analyze(level, maxStates: 0).status,
      SolveStatus.limitReached,
    );
  });
}
