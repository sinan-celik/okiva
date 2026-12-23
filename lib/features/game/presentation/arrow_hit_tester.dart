import 'dart:math' as math;

import 'package:flutter/painting.dart';

import '../domain/puzzle.dart';

abstract final class ArrowHitTester {
  static int? hit(PuzzleGame game, Offset point, double side) {
    final cell = side / game.level.size;
    final radius = math.max(23.0, cell * .57);
    int? selected;
    var best = radius;
    for (final p in game.remaining.values) {
      final a = Offset((p.x + .5) * cell, (p.y + .5) * cell);
      final b =
          a +
          Offset(p.dx.toDouble(), p.dy.toDouble()) * ((p.length - 1) * cell);
      final v = b - a;
      final relative = point - a;
      final t =
          ((relative.dx * v.dx + relative.dy * v.dy) /
                  (v.dx * v.dx + v.dy * v.dy))
              .clamp(0.0, 1.0);
      final distance = (point - (a + v * t)).distance;
      if (distance < best) {
        best = distance;
        selected = p.id;
      }
    }
    return selected;
  }
}
