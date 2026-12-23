import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/core/config/game_config.dart';

void main() {
  test('admin is disabled by default', () {
    expect(GameConfig.adminEnabled, isFalse);
    expect(GameConfig.levelCount, 1500);
  });
}
