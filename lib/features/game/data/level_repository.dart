import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:okiva/core/config/game_config.dart';

import '../domain/puzzle.dart';

class LevelRepository {
  const LevelRepository();
  static final Map<int, Future<Map<int, PuzzleLevel>>> _packs = {};

  Future<PuzzleLevel> load(int level) async {
    if (level < 1 || level > GameConfig.levelCount) {
      throw RangeError.range(level, 1, GameConfig.levelCount);
    }
    final pack = ((level - 1) ~/ 100) + 1;
    final levels = await _packs.putIfAbsent(pack, () => _readPack(pack));
    final result = levels[level];
    if (result == null) throw StateError('Missing level $level');
    return result;
  }

  static Future<Map<int, PuzzleLevel>> _readPack(int pack) async {
    final name = 'assets/levels/pack_${pack.toString().padLeft(3, '0')}.json';
    try {
      final data =
          jsonDecode(await rootBundle.loadString(name)) as Map<String, dynamic>;
      return {
        for (final item in data['levels'] as List<dynamic>)
          (item as Map<String, dynamic>)['id'] as int: PuzzleLevel.fromJson(
            item,
          ),
      };
    } catch (_) {
      // Failed loads must be retryable, not cached forever.
      _packs.remove(pack);
      rethrow;
    }
  }
}
