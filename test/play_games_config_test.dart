import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/services/play_games/play_games_gateway.dart';

void main() {
  test('Play Games is opt-in and never has fabricated IDs', () {
    expect(PlayGamesConfig.enabled, isFalse);
    expect(PlayGamesConfig.achievementIds.length, 10);
    expect(
      PlayGamesConfig.achievementIds.values.every((id) => id.isEmpty),
      isTrue,
    );
  });
}
