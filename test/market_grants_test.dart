import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/market/data/market_grants.dart';
import 'package:okiva/features/helpers/domain/help_card.dart';
import 'package:okiva/features/helpers/domain/economy_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));
  test('same verified grant cannot mint twice', () async {
    expect(
      await MarketGrants.grantOnce('test_receipt_1', HelpCard.hint, 5),
      isTrue,
    );
    expect(
      await MarketGrants.grantOnce('test_receipt_1', HelpCard.hint, 5),
      isFalse,
    );
    expect((await EconomyStore.load()).balance(HelpCard.hint), 8);
  });
  test('invalid grants do not alter balances', () async {
    expect(await MarketGrants.grantOnce('', HelpCard.hint, 5), isFalse);
    expect(
      await MarketGrants.grantOnce('negative', HelpCard.hint, -1),
      isFalse,
    );
    expect((await EconomyStore.load()).balance(HelpCard.hint), 3);
  });
}
