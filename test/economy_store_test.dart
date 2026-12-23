import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/helpers/domain/economy_store.dart';
import 'package:okiva/features/helpers/domain/help_inventory.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('migrates legacy balances and claim credits once', () async {
    SharedPreferences.setMockInitialValues({
      'v08_help_grant': true,
      'help_hint': 0,
      'achievement_reward_claims_v1': <String>['levels_10'],
    });
    final inventory = await HelpInventory.load();
    expect(inventory.count(HelpCard.hint), 1);
    expect(await inventory.consume(HelpCard.hint), true);
    expect((await HelpInventory.load()).count(HelpCard.hint), 0);
    expect((await EconomyStore.load()).claims, contains('levels_10'));
  });

  test(
    'malformed economy record fails closed rather than resetting purchases',
    () async {
      SharedPreferences.setMockInitialValues({EconomyStore.key: '{invalid'});
      expect(EconomyStore.load(), throwsFormatException);
    },
  );
}
