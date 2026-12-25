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
  test('eraser spends once and animates/removes both chain members', () async {
    SharedPreferences.setMockInitialValues({'v08_help_grant': true});
    final game = PuzzleGame(
      const PuzzleLevel(
        1,
        6,
        [ArrowPiece(1, 0, 1, 1, 0, 2), ArrowPiece(2, 0, 3, 1, 0, 2)],
        chainGroups: [
          [1, 2],
        ],
      ),
    );
    final inventory = await HelpInventory.load();
    final before = inventory.count(HelpCard.eraser);
    var animatedArrow = 0;
    final result = await HelpActionService.apply(
      game,
      inventory,
      HelpCard.eraser,
      1,
      beforeRemove: (id) async {
        animatedArrow = id;
        expect(game.remaining.length, 2);
      },
    );

    expect(result.status, HelpActionStatus.applied);
    expect(result.targetId, 1);
    expect(animatedArrow, 1);
    expect(game.remaining, isEmpty);
    expect((await HelpInventory.load()).count(HelpCard.eraser), before - 1);
  });
  test(
    'path clearer removes both members of the blocking chain once',
    () async {
      SharedPreferences.setMockInitialValues({'v08_help_grant': true});
      final game = PuzzleGame(
        const PuzzleLevel(
          1,
          6,
          [
            ArrowPiece(1, 0, 2, 1, 0, 2),
            ArrowPiece(2, 4, 1, 0, 1, 2),
            ArrowPiece(3, 4, 4, 0, 1, 2),
          ],
          chainGroups: [
            [2, 3],
          ],
        ),
      );
      final inventory = await HelpInventory.load();
      final before = inventory.count(HelpCard.pathClearer);
      var animatedArrow = 0;
      final result = await HelpActionService.apply(
        game,
        inventory,
        HelpCard.pathClearer,
        1,
        beforeRemove: (id) async {
          animatedArrow = id;
          expect(game.remaining.length, 3);
        },
      );

      expect(result.status, HelpActionStatus.applied);
      expect(result.targetId, 2);
      expect(animatedArrow, 2);
      expect(game.remaining.keys, {1});
      expect(game.canMove(1), isTrue);
      expect(
        (await HelpInventory.load()).count(HelpCard.pathClearer),
        before - 1,
      );
    },
  );
}
