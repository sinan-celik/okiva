import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/services/monetization/monetization_contracts.dart';

void main() {
  test('unconfigured purchase never succeeds', () async {
    const gateway = DisabledPurchaseGateway();
    expect(await gateway.isConfigured, isFalse);
    expect(
      await gateway.buy(StoreCatalog.starterHelpers),
      PurchaseOutcome.unavailable,
    );
    expect(
      await gateway.restoreEntitlement(StoreCatalog.adFreeEntitlement),
      isFalse,
    );
  });
  test('unconfigured reward never grants hearts', () async {
    expect(
      await const DisabledRewardGrant().verifyAndGrant('test', 3),
      isFalse,
    );
  });
}
