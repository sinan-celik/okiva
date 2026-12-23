import 'dart:convert';
import 'package:flutter/services.dart';

class DifficultyRating {
  const DifficultyRating(this.score, this.firstMoves, this.depth,
      {this.breakActions = 0, this.rotateActions = 0});
  final double score;
  final int firstMoves;
  final int depth;
  final int breakActions;
  final int rotateActions;

  /// Mechanic effort is additive, separate from dependency-chain depth.
  double get mechanicAdjustedScore =>
      score + breakActions * 1.5 + rotateActions * 2.0;
  int get tier => mechanicAdjustedScore < 16
      ? 1
      : mechanicAdjustedScore < 23
          ? 2
          : mechanicAdjustedScore < 32
              ? 3
              : mechanicAdjustedScore < 43
                  ? 4
                  : 5;
  String get band =>
      const ['starter', 'easy', 'medium', 'hard', 'expert'][tier - 1];
}

class DifficultyRepository {
  const DifficultyRepository();
  Future<Map<int, DifficultyRating>> load() async {
    final json = jsonDecode(
            await rootBundle.loadString('assets/levels/difficulty_report.json'))
        as Map<String, dynamic>;
    return {
      for (final item in json['levels'] as List<dynamic>)
        (item as Map<String, dynamic>)['id'] as int: DifficultyRating(
          (item['score'] as num).toDouble(),
          item['legalFirstMoves'] as int,
          item['dependencyDepth'] as int,
          breakActions: (item['breakActions'] as num?)?.toInt() ?? 0,
          rotateActions: (item['rotateActions'] as num?)?.toInt() ?? 0,
        ),
    };
  }
}
