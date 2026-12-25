import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('all packaged levels use valid solved two-arrow chain groups', () async {
    final ids = <int>{};
    for (var packNumber = 1; packNumber <= 15; packNumber++) {
      final pack = jsonDecode(
        await rootBundle.loadString(
          'assets/levels/pack_${packNumber.toString().padLeft(3, '0')}.json',
        ),
      ) as Map<String, dynamic>;
      for (final value in pack['levels'] as List<dynamic>) {
        final data = value as Map<String, dynamic>;
        final id = data['id'] as int;
        expect(ids.add(id), isTrue, reason: 'duplicate level $id');
        final mechanics =
            data['mechanics'] as Map<String, dynamic>? ?? const {};
        final linked = mechanics['linkedArrows'] as Map<String, dynamic>?;
        expect(linked == null || linked.isEmpty, isTrue, reason: 'level $id');

        final pieceIds = (data['pieces'] as List<dynamic>)
            .map((piece) => (piece as Map<String, dynamic>)['id'] as int)
            .toSet();
        final groupedIds = <int>{};
        final groups = mechanics['chainGroups'] as List<dynamic>? ?? const [];
        for (final value in groups) {
          final group = (value as List<dynamic>).cast<int>();
          expect(group, hasLength(2), reason: 'level $id');
          expect(group[0], isNot(group[1]), reason: 'level $id');
          for (final member in group) {
            expect(pieceIds.contains(member), isTrue, reason: 'level $id');
            expect(groupedIds.add(member), isTrue, reason: 'level $id');
          }
        }

        final level = PuzzleLevel.fromJson(data);
        final game = PuzzleGame(level);
        final result = const PuzzleSolver().analyze(level);
        expect(result.status, SolveStatus.solved, reason: 'level $id');
        for (final action in result.actions) {
          if (action < 0) {
            final stone = level.breakableStones[-action - 1];
            expect(game.hitBreakable(stone), isTrue, reason: 'level $id');
          } else if (game.isFrozen(action)) {
            expect(game.thaw(action), isTrue, reason: 'level $id');
          } else if (!game.canMove(action) && game.canRotate(action)) {
            expect(game.rotate(action), isTrue, reason: 'level $id');
          } else {
            expect(game.remove(action), isTrue, reason: 'level $id');
          }
        }
        expect(game.isComplete, isTrue, reason: 'level $id replay');
      }
    }
    expect(ids, hasLength(1500));
  });
}
