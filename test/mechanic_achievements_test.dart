import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/progress/data/progress_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('mechanic achievements count distinct levels only', () async {
    SharedPreferences.setMockInitialValues({});
    const repo = ProgressRepository();
    await repo.recordMechanic(20, 'break');
    await repo.recordMechanic(20, 'break');
    await repo.recordMechanic(48, 'break');
    await repo.recordMechanic(48, 'rotate');
    await repo.recordMechanic(48, 'combo');
    final snapshot = await repo.load();
    expect(snapshot.brokenLevels, {20, 48});
    expect(snapshot.rotatedLevels, {48});
    expect(snapshot.comboLevels, {48});
  });
}
