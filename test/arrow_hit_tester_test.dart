import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/presentation/arrow_hit_tester.dart';

void main() {
  test('off-center tap selects the arrow', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [ArrowPiece(5, 1, 2, 1, 0, 3)]),
    );
    expect(ArrowHitTester.hit(game, const Offset(100, 146), 300), 5);
  });

  test('distant tap selects nothing', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [ArrowPiece(5, 1, 2, 1, 0, 3)]),
    );
    expect(ArrowHitTester.hit(game, const Offset(290, 290), 300), isNull);
  });
}
