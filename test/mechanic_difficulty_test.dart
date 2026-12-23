import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/data/difficulty_repository.dart';

void main() {
  test('mechanic actions contribute to the provisional score', () {
    const rating = DifficultyRating(
      20,
      2,
      5,
      breakActions: 2,
      rotateActions: 1,
    );
    expect(rating.mechanicAdjustedScore, 25);
    expect(rating.tier, 3);
  });
}
