import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/data/difficulty_repository.dart';

void main() {
  test('five difficulty tiers have stable boundaries', () {
    expect(const DifficultyRating(15.9, 5, 2).tier, 1);
    expect(const DifficultyRating(16, 5, 2).tier, 2);
    expect(const DifficultyRating(23, 3, 4).tier, 3);
    expect(const DifficultyRating(32, 2, 6).tier, 4);
    expect(const DifficultyRating(43, 2, 6).tier, 5);
  });
}
