import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/features/game/domain/game_progress_service.dart';
import 'package:okiva/features/progress/data/progress_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('records move and hint outside the game widget', () async {
    SharedPreferences.setMockInitialValues({});
    const service = GameProgressService();
    await service.recordMove();
    await service.recordHint();
    final snapshot = await const ProgressRepository().load();
    expect(snapshot.moves, 1);
    expect(snapshot.hintsUsed, 1);
  });

  test('combined mechanics are recorded on completion', () async {
    SharedPreferences.setMockInitialValues({});
    const service = GameProgressService();
    final completedCount = await service.complete(
      48,
      usedBreakable: true,
      usedRotation: true,
    );
    final snapshot = await const ProgressRepository().load();
    expect(completedCount, 1);
    expect(snapshot.completed, contains(48));
    expect(snapshot.comboLevels, contains(48));
  });
}
