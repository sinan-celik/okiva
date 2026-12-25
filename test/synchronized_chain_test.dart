import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/domain/puzzle_solver.dart';
import 'package:okiva/features/game/presentation/arrow_hit_tester.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const a = ArrowPiece(1, 0, 1, 1, 0, 2);
  const b = ArrowPiece(2, 0, 3, 1, 0, 2);
  test('touch either arrow removes both in one atomic move', () {
    final game = PuzzleGame(
      const PuzzleLevel(
        1,
        6,
        [a, b],
        chainGroups: [
          [1, 2],
        ],
      ),
    );
    expect(game.canMove(2), isTrue);
    expect(game.remove(2), isTrue);
    expect(game.remaining, isEmpty);
  });
  test('force removal clears both chain members from either target', () {
    for (final id in [1, 2]) {
      final game = PuzzleGame(
        const PuzzleLevel(
          1,
          6,
          [a, b],
          chainGroups: [
            [1, 2],
          ],
        ),
      );

      expect(game.isChained(1), isTrue);
      expect(game.isChained(2), isTrue);
      expect(game.forceRemove(id), isTrue);
      expect(game.remaining, isEmpty);
      expect(game.forceRemove(id), isFalse);
    }
  });
  test('tapping either rendered member resolves to the same atomic move', () {
    for (final tap in [const Offset(40, 60), const Offset(40, 140)]) {
      final game = PuzzleGame(
        const PuzzleLevel(
          1,
          6,
          [a, b],
          chainGroups: [
            [1, 2],
          ],
        ),
      );
      final selected = ArrowHitTester.hit(game, tap, 240);

      expect(selected, isNotNull);
      expect(game.remove(selected!), isTrue);
      expect(game.remaining, isEmpty);
    }
  });
  test('solver removes synchronized chain members in one action', () {
    const level = PuzzleLevel(
      1,
      6,
      [a, b],
      chainGroups: [
        [1, 2],
      ],
    );
    final result = const PuzzleSolver().analyze(level);
    expect(result.status, SolveStatus.solved);
    expect(result.actions, [1]);
    final game = PuzzleGame(level);
    for (final action in result.actions) {
      expect(game.remove(action), isTrue);
    }
    expect(game.isComplete, isTrue);
  });
  test('one blocked member prevents both from moving', () {
    const blocker = ArrowPiece(3, 3, 3, 0, 1, 2);
    final game = PuzzleGame(
      const PuzzleLevel(
        2,
        6,
        [a, b, blocker],
        chainGroups: [
          [1, 2],
        ],
      ),
    );
    expect(game.canMove(1), isFalse);
    expect(game.remove(1), isFalse);
    expect(game.remaining.length, 3);
  });
  test('invalid or overlapping groups are rejected', () {
    expect(
      () => PuzzleGame(
        const PuzzleLevel(
          3,
          6,
          [a, b],
          chainGroups: [
            [1, 2],
            [1, 2],
          ],
        ),
      ),
      throwsFormatException,
    );
    expect(
      () => PuzzleGame(
        const PuzzleLevel(
          4,
          6,
          [a, b],
          chainGroups: [
            [1],
          ],
        ),
      ),
      throwsFormatException,
    );
  });

  test('Dart game rules solve every shipped chain-enabled level', () async {
    final proof = jsonDecode(
      await rootBundle.loadString('assets/levels/validation_1001_1500.json'),
    ) as Map<String, dynamic>;
    final packs = <int, Map<int, Map<String, dynamic>>>{};
    var chainLevelCount = 0;
    var chainGroupCount = 0;

    for (final proofValue in proof['levels'] as List<dynamic>) {
      final record = proofValue as Map<String, dynamic>;
      if ((record['chainGroups'] as num) == 0) continue;
      final id = record['level'] as int;
      final packNumber = ((id - 1) ~/ 100) + 1;
      final pack = packs.putIfAbsent(packNumber, () => {});
      if (pack.isEmpty) {
        final data = jsonDecode(
          await rootBundle.loadString(
            'assets/levels/pack_${packNumber.toString().padLeft(3, '0')}.json',
          ),
        ) as Map<String, dynamic>;
        for (final levelValue in data['levels'] as List<dynamic>) {
          final level = levelValue as Map<String, dynamic>;
          pack[level['id'] as int] = level;
        }
      }

      final level = PuzzleLevel.fromJson(pack[id]!);
      final result = const PuzzleSolver().analyze(level);
      expect(result.status, SolveStatus.solved, reason: 'level $id');
      final game = PuzzleGame(level);
      for (final action in result.actions) {
        expect(
          game.remaining.containsKey(action),
          isTrue,
          reason: 'level $id action $action',
        );
        if (game.isFrozen(action)) {
          expect(game.thaw(action), isTrue, reason: 'level $id thaw $action');
        } else {
          expect(
            game.remove(action),
            isTrue,
            reason: 'level $id remove $action',
          );
        }
      }
      expect(game.isComplete, isTrue, reason: 'level $id');
      chainLevelCount++;
      chainGroupCount += level.chainGroups.length;
    }

    expect(chainLevelCount, 334);
    expect(chainGroupCount, 361);
  });
}
