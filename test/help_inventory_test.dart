import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/helpers/domain/help_inventory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('fresh install starts with three of each card', () async {
    SharedPreferences.setMockInitialValues({});
    final inventory = await HelpInventory.load();
    expect(inventory.count(HelpCard.eraser), 3);
    expect(inventory.count(HelpCard.pathClearer), 3);
  });

  test(
    'one-time returning-player grant restores three erasers and path clearers',
    () async {
      SharedPreferences.setMockInitialValues({
        'help_eraser': 0,
        'help_pathClearer': 1,
        'help_hint': 2,
      });
      final inventory = await HelpInventory.load();
      expect(inventory.count(HelpCard.eraser), 3);
      expect(inventory.count(HelpCard.pathClearer), 4);
      expect(inventory.count(HelpCard.hint), 2);
      final second = await HelpInventory.load();
      expect(second.count(HelpCard.eraser), 3);
      expect(second.count(HelpCard.pathClearer), 4);
    },
  );

  test('card usage persists without going below zero', () async {
    SharedPreferences.setMockInitialValues({'v08_help_grant': true});
    final inventory = await HelpInventory.load();
    expect(await inventory.consume(HelpCard.hint), true);
    final reloaded = await HelpInventory.load();
    expect(reloaded.count(HelpCard.hint), 2);
    expect(await reloaded.consume(HelpCard.hint), true);
    expect(await reloaded.consume(HelpCard.hint), true);
    expect(await reloaded.consume(HelpCard.hint), false);
  });
  test(
    'reward ledger credits are consumed once across stale inventory instances',
    () async {
      SharedPreferences.setMockInitialValues({
        'v08_help_grant': true,
        'help_hint': 0,
        'achievement_reward_claims_v1': <String>['levels_10'],
      });
      final first = await HelpInventory.load();
      final stale = await HelpInventory.load();
      expect(first.count(HelpCard.hint), 1);
      expect(await first.consume(HelpCard.hint), true);
      expect(await stale.consume(HelpCard.hint), false);
      expect((await HelpInventory.load()).count(HelpCard.hint), 0);
    },
  );

  test('concurrent spends cannot duplicate a single reward', () async {
    SharedPreferences.setMockInitialValues({
      'v08_help_grant': true,
      'help_hint': 0,
      'achievement_reward_claims_v1': <String>['levels_10'],
    });
    final a = await HelpInventory.load();
    final b = await HelpInventory.load();
    final outcomes = await Future.wait([
      a.consume(HelpCard.hint),
      b.consume(HelpCard.hint),
    ]);
    expect(outcomes.where((ok) => ok).length, 1);
  });
}
