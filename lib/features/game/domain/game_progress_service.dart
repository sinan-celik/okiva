import 'dart:async';

import '../../progress/data/progress_repository.dart';
import '../../../services/play_games/play_games_gateway.dart';

/// Persists game events and schedules optional Play Games synchronization.
/// No Flutter widget or animation state belongs in this service.
class GameProgressService {
  const GameProgressService({this.repository = const ProgressRepository()});
  final ProgressRepository repository;

  Future<void> recordMove({int count = 1}) =>
      repository.recordMove(count: count);
  Future<void> recordHint() => repository.recordHint();
  Future<void> recordMechanic(int level, String mechanic) =>
      repository.recordMechanic(level, mechanic);

  Future<int> complete(
    int level, {
    required bool usedBreakable,
    required bool usedRotation,
  }) async {
    if (usedBreakable && usedRotation) {
      await repository.recordMechanic(level, 'combo');
    }
    await repository.complete(level);
    final snapshot = await repository.load();
    // Play Games is optional. Local progress must not depend on network success.
    unawaited(_sync(snapshot));
    return snapshot.completedCount;
  }

  Future<void> _sync(ProgressSnapshot snapshot) async {
    try {
      final gateway = GooglePlayGamesGateway.instance;
      await gateway.syncCompleted(snapshot.completedCount);
      await gateway.syncMechanics(
        snapshot.brokenLevels.length,
        snapshot.rotatedLevels.length,
        snapshot.comboLevels.length,
      );
    } catch (_) {
      // Offline or unavailable Play Games must not block local completion.
    }
  }
}
