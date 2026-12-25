import 'package:okiva/core/config/game_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A compact local progression model. Existing `level` keys remain compatible.
class ProgressSnapshot {
  const ProgressSnapshot(
    this.unlocked,
    this.completed,
    this.moves,
    this.hintsUsed, {
    this.brokenLevels = const <int>{},
    this.rotatedLevels = const <int>{},
    this.comboLevels = const <int>{},
  });
  final int unlocked;
  final Set<int> completed;
  final int moves;
  final int hintsUsed;
  final Set<int> brokenLevels, rotatedLevels, comboLevels;
  int get completedCount => completed.length;
}

class ProgressRepository {
  const ProgressRepository();

  Future<ProgressSnapshot> load() async {
    final prefs = await SharedPreferences.getInstance();
    final unlocked = (prefs.getInt('level') ?? 1)
        .clamp(1, GameConfig.levelCount)
        .toInt();
    final saved = prefs.getStringList('completed_levels');
    // Previous versions only tracked highest unlocked level. Migrate its
    // earlier levels as completed without resetting the player's progress.
    final completed = saved == null
        ? {for (var id = 1; id < unlocked; id++) id}
        : saved
              .map(int.tryParse)
              .whereType<int>()
              .where((id) => id >= 1 && id <= GameConfig.levelCount)
              .toSet();
    return ProgressSnapshot(
      unlocked,
      completed,
      prefs.getInt('successful_moves') ?? 0,
      prefs.getInt('hints_used') ?? 0,
      brokenLevels: _readMechanicLevels(prefs, 'mechanic_broken_levels'),
      rotatedLevels: _readMechanicLevels(prefs, 'mechanic_rotated_levels'),
      comboLevels: _readMechanicLevels(prefs, 'mechanic_combo_levels'),
    );
  }

  static Set<int> _readMechanicLevels(SharedPreferences prefs, String key) =>
      (prefs.getStringList(key) ?? const <String>[])
          .map(int.tryParse)
          .whereType<int>()
          .where((id) => id >= 1 && id <= GameConfig.levelCount)
          .toSet();

  /// Idempotent per level, so replaying a level cannot farm achievements.
  Future<void> recordMechanic(int level, String mechanic) async {
    if (GameConfig.adminEnabled) return;
    const keys = <String, String>{
      'break': 'mechanic_broken_levels',
      'rotate': 'mechanic_rotated_levels',
      'combo': 'mechanic_combo_levels',
    };
    final key = keys[mechanic];
    if (key == null || level < 1 || level > GameConfig.levelCount) return;
    final prefs = await SharedPreferences.getInstance();
    final values = _readMechanicLevels(prefs, key);
    if (values.add(level)) {
      final sorted = values.toList()..sort();
      await prefs.setStringList(key, sorted.map((id) => '$id').toList());
    }
  }

  Future<void> recordMove({int count = 1}) async {
    if (count < 1) {
      throw ArgumentError.value(count, 'count', 'Must be positive');
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
      'successful_moves',
      (prefs.getInt('successful_moves') ?? 0) + count,
    );
  }

  Future<void> recordHint() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('hints_used', (prefs.getInt('hints_used') ?? 0) + 1);
  }

  Future<void> complete(int level) async {
    final prefs = await SharedPreferences.getInstance();
    final snapshot = await load();
    final completed = {...snapshot.completed, level}.toList()..sort();
    await prefs.setStringList(
      'completed_levels',
      completed.map((id) => '$id').toList(),
    );
    final next = level < GameConfig.levelCount
        ? level + 1
        : GameConfig.levelCount;
    if (next > snapshot.unlocked) await prefs.setInt('level', next);
  }
}
