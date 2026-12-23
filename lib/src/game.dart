import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';

class ArrowPiece {
  const ArrowPiece(this.id, this.x, this.y, this.dx, this.dy, this.length);
  final int id, x, y, dx, dy, length;
  factory ArrowPiece.fromJson(Map<String, dynamic> j) => ArrowPiece(
    j['id'] as int,
    j['x'] as int,
    j['y'] as int,
    j['dx'] as int,
    j['dy'] as int,
    j['length'] as int,
  );
  Iterable<(int, int)> get cells sync* {
    for (var i = 0; i < length; i++) {
      yield (x + dx * i, y + dy * i);
    }
  }
}

class PuzzleLevel {
  const PuzzleLevel(this.id, this.size, this.pieces);
  final int id, size;
  final List<ArrowPiece> pieces;
  factory PuzzleLevel.fromJson(Map<String, dynamic> j) => PuzzleLevel(
    j['id'] as int,
    j['size'] as int,
    (j['pieces'] as List)
        .map((p) => ArrowPiece.fromJson(p as Map<String, dynamic>))
        .toList(),
  );
}

// Board coordinates are cell centers. Strokes have radius 0.11 cells,
// so two centerlines must remain at least 0.22 cells apart.
class _Point {
  const _Point(this.x, this.y);
  final double x, y;
  _Point operator +(_Point p) => _Point(x + p.x, y + p.y);
  _Point operator -(_Point p) => _Point(x - p.x, y - p.y);
  _Point operator *(double k) => _Point(x * k, y * k);
  double dot(_Point p) => x * p.x + y * p.y;
  double cross(_Point p) => x * p.y - y * p.x;
}

class CollisionGeometry {
  static const clearance = 0.22;
  static (_Point, _Point) segment(ArrowPiece p) => (
    _Point(p.x.toDouble(), p.y.toDouble()),
    _Point(
      (p.x + p.dx * (p.length - 1)).toDouble(),
      (p.y + p.dy * (p.length - 1)).toDouble(),
    ),
  );

  static double _pointDistance(_Point p, _Point a, _Point b) {
    final v = b - a;
    final denom = v.dot(v);
    if (denom < 1e-12) return math.sqrt((p - a).dot(p - a));
    final t = ((p - a).dot(v) / denom).clamp(0.0, 1.0);
    final d = p - (a + v * t);
    return math.sqrt(d.dot(d));
  }

  static bool touches(_Point a, _Point b, _Point c, _Point d) {
    final r = b - a;
    final s = d - c;
    final denom = r.cross(s);
    if (denom.abs() > 1e-10) {
      final t = (c - a).cross(s) / denom;
      final u = (c - a).cross(r) / denom;
      if (t >= 0 && t <= 1 && u >= 0 && u <= 1) return true;
    }
    final distance = [
      _pointDistance(a, c, d),
      _pointDistance(b, c, d),
      _pointDistance(c, a, b),
      _pointDistance(d, a, b),
    ].reduce(math.min);
    return distance < clearance - 1e-8;
  }

  static bool overlap(ArrowPiece a, ArrowPiece b) {
    final (a0, a1) = segment(a);
    final (b0, b1) = segment(b);
    return touches(a0, a1, b0, b1);
  }

  // Since each arrow is collinear with its movement direction, the swept
  // footprint is a single extended segment, not a collection of sampled cells.
  static bool exitBlocked(ArrowPiece p, ArrowPiece other, int size) {
    final (tail, head) = segment(p);
    final (c, d) = segment(other);
    final direction = _Point(p.dx.toDouble(), p.dy.toDouble());
    final travel = (size + p.length + 2).toDouble();
    return touches(tail, head + direction * travel, c, d);
  }
}

class PuzzleGame {
  PuzzleGame(this.level) : remaining = {for (final p in level.pieces) p.id: p} {
    for (final p in level.pieces) {
      if (p.length < 2 ||
          p.length > 8 ||
          p.dx.abs() > 1 ||
          p.dy.abs() > 1 ||
          (p.dx == 0 && p.dy == 0) ||
          p.cells.any(
            (c) =>
                c.$1 < 0 ||
                c.$1 >= level.size ||
                c.$2 < 0 ||
                c.$2 >= level.size,
          )) {
        throw FormatException('Invalid arrow ${p.id} in level ${level.id}');
      }
    }
    for (var i = 0; i < level.pieces.length; i++) {
      for (var j = i + 1; j < level.pieces.length; j++) {
        if (CollisionGeometry.overlap(level.pieces[i], level.pieces[j])) {
          throw FormatException('Overlapping arrows in level ${level.id}');
        }
      }
    }
  }
  final PuzzleLevel level;
  final Map<int, ArrowPiece> remaining;
  bool get isComplete => remaining.isEmpty;
  bool canMove(int id) {
    final p = remaining[id];
    if (p == null) return false;
    return !remaining.values.any(
      (other) =>
          other.id != id && CollisionGeometry.exitBlocked(p, other, level.size),
    );
  }

  bool remove(int id) {
    if (!canMove(id)) return false;
    remaining.remove(id);
    return true;
  }
}

class LevelRepository {
  static Future<PuzzleLevel> load(int level) async {
    final pack = ((level - 1) ~/ 100) + 1;
    final name = 'assets/levels/pack_${pack.toString().padLeft(3, '0')}.json';
    final raw = await rootBundle.loadString(name);
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final levels = data['levels'] as List;
    for (final item in levels) {
      final j = item as Map<String, dynamic>;
      if (j['id'] == level) return PuzzleLevel.fromJson(j);
    }
    throw StateError('Level $level not present in $name');
  }
}
