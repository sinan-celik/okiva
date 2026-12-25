import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/progress/data/progress_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('migrates previous level 120 progress into completed levels', () async {
    SharedPreferences.setMockInitialValues({'level': 120});
    final snapshot = await const ProgressRepository().load();
    expect(snapshot.unlocked, 120);
    expect(snapshot.completedCount, 119);
    expect(snapshot.completed.contains(120), false);
  });

  test('replaying an earlier level never reduces unlocked progress', () async {
    SharedPreferences.setMockInitialValues({'level': 120});
    const repo = ProgressRepository();
    await repo.complete(30);
    final snapshot = await repo.load();
    expect(snapshot.unlocked, 120);
    expect(snapshot.completed.contains(30), true);
  });

  test('achievement counters persist', () async {
    SharedPreferences.setMockInitialValues({'level': 1});
    const repo = ProgressRepository();
    await repo.recordMove();
    await repo.recordHint();
    final snapshot = await repo.load();
    expect(snapshot.moves, 1);
    expect(snapshot.hintsUsed, 1);
  });

  test('records one successful move per removed arrow', () async {
    SharedPreferences.setMockInitialValues({'successful_moves': 4});
    await const ProgressRepository().recordMove(count: 2);
    final snapshot = await const ProgressRepository().load();
    expect(snapshot.moves, 6);
  });
}
