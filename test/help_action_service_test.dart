import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/helpers/domain/help_action_service.dart';
import 'package:okiva/features/helpers/domain/help_inventory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('empty board does not spend a hint', () async {
    SharedPreferences.setMockInitialValues({'v08_help_grant': true});
    final game = PuzzleGame(const PuzzleLevel(1, 6, []));
    final inventory = await HelpInventory.load();
    final before = inventory.count(HelpCard.hint);
    final result = await HelpActionService.hint(game, inventory);
    expect(result.status, HelpActionStatus.noTarget);
    expect((await HelpInventory.load()).count(HelpCard.hint), before);
  });
  test('invalid target does not spend eraser', () async {
    SharedPreferences.setMockInitialValues({'v08_help_grant': true});
    final game = PuzzleGame(const PuzzleLevel(1, 6, []));
    final inventory = await HelpInventory.load();
    final before = inventory.count(HelpCard.eraser);
    final result = await HelpActionService.apply(
      game,
      inventory,
      HelpCard.eraser,
      999,
    );
    expect(result.status, HelpActionStatus.noTarget);
    expect((await HelpInventory.load()).count(HelpCard.eraser), before);
  });
}
