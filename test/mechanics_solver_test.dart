import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  const key = ArrowPiece(1, 0, 0, 1, 0, 2);
  const dependent = ArrowPiece(2, 0, 3, 1, 0, 2);

  test('ice thaws without removing an arrow', () {
    final game = PuzzleGame(const PuzzleLevel(80, 6, [key], frozenArrows: [1]));
    expect(game.canMove(1), isFalse);
    expect(game.thaw(1), isTrue);
    expect(game.remaining.length, 1);
    expect(game.canMove(1), isTrue);
    expect(game.remove(1), isTrue);
  });

  test('linked prerequisite is enforced', () {
    final game = PuzzleGame(
      const PuzzleLevel(150, 6, [key, dependent], linkedArrows: {2: 1}),
    );
    expect(game.canMove(2), isFalse);
    expect(game.remove(1), isTrue);
    expect(game.canMove(2), isTrue);
  });

  test('solver handles combined key lock ice and links', () {
    const level = PuzzleLevel(
      200,
      6,
      [key, dependent],
      keyArrow: 1,
      lockedArrow: 2,
      frozenArrows: [1],
      linkedArrows: {2: 1},
    );
    expect(const PuzzleSolver().solve(level), [1, 1, 2]);
  });

  solverStatusTests();

  test('cyclic prerequisites cannot be solved', () {
    const level = PuzzleLevel(
      201,
      6,
      [key, dependent],
      linkedArrows: {1: 2, 2: 1},
    );
    expect(const PuzzleSolver().solve(level), isNull);
  });
}

// The status API avoids reporting a timeout as a genuinely impossible puzzle.
void solverStatusTests() {
  test('bounded solver reports limits distinctly', () {
    const first = ArrowPiece(1, 0, 0, 1, 0, 2);
    const second = ArrowPiece(2, 0, 3, 1, 0, 2);
    const level = PuzzleLevel(1, 6, [first, second]);
    final solver = PuzzleSolver();
    expect(
      solver.analyze(level, maxStates: 0).status,
      SolveStatus.limitReached,
    );
    expect(solver.analyze(level).status, SolveStatus.solved);
    expect(solver.analyze(level).actions.length, 2);
  });
}
