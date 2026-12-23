import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';

void main() {
  test('key unlocks locked arrow without changing geometry', () {
    const key = ArrowPiece(1, 0, 0, 1, 0, 2);
    const locked = ArrowPiece(2, 0, 3, 1, 0, 2);
    final game = PuzzleGame(
      const PuzzleLevel(501, 6, [key, locked], keyArrow: 1, lockedArrow: 2),
    );
    expect(game.canMove(2), isFalse);
    expect(game.remove(1), isTrue);
    expect(game.canMove(2), isTrue);
    expect(game.remove(2), isTrue);
    expect(game.isComplete, isTrue);
  });
}
