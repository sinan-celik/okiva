import 'dart:math' as math;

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
  const PuzzleLevel(
    this.id,
    this.size,
    this.pieces, {
    this.keyArrow,
    this.lockedArrow,
    this.frozenArrows = const [],
    this.linkedArrows = const {},
    this.stones = const [],
    this.breakableStones = const [],
    this.rotatableArrows = const [],
    this.chainGroups = const [],
  });
  final int id, size;
  final List<ArrowPiece> pieces;
  final int? keyArrow;
  final int? lockedArrow;

  /// Ice requires one safe thaw tap before the arrow can be moved.
  final List<int> frozenArrows;

  /// dependentArrow -> prerequisiteArrow; the prerequisite must be removed first.
  final Map<int, int> linkedArrows;

  /// Simultaneous two-arrow groups, distinct from legacy prerequisites.
  final List<List<int>> chainGroups;

  /// Permanent impassable cells. Only used where at least one solution exists.
  final List<(int, int)> stones;

  /// Breakable cells need two taps; the second removes the obstacle.
  final List<(int, int)> breakableStones;

  /// Rotatable arrows reverse direction in place, preserving occupied cells.
  final List<int> rotatableArrows;

  factory PuzzleLevel.fromJson(Map<String, dynamic> j) => PuzzleLevel(
    j['id'] as int,
    j['size'] as int,
    (j['pieces'] as List<dynamic>)
        .map((p) => ArrowPiece.fromJson(p as Map<String, dynamic>))
        .toList(),
    keyArrow: (j['mechanics'] as Map<String, dynamic>?)?['keyArrow'] as int?,
    lockedArrow:
        (j['mechanics'] as Map<String, dynamic>?)?['lockedArrow'] as int?,
    frozenArrows:
        ((j['mechanics'] as Map<String, dynamic>?)?['frozenArrows']
                    as List<dynamic>? ??
                const [])
            .cast<int>(),
    linkedArrows:
        (((j['mechanics'] as Map<String, dynamic>?)?['linkedArrows']
                    as Map<String, dynamic>?) ??
                const {})
            .map((k, v) => MapEntry(int.parse(k), v as int)),
    stones:
        (((j['mechanics'] as Map<String, dynamic>?)?['stones']
                    as List<dynamic>?) ??
                const [])
            .map((v) => ((v as List<dynamic>)[0] as int, v[1] as int))
            .toList(),
    breakableStones:
        (((j['mechanics'] as Map<String, dynamic>?)?['breakableStones']
                    as List<dynamic>?) ??
                const [])
            .map((v) => ((v as List<dynamic>)[0] as int, v[1] as int))
            .toList(),
    chainGroups:
        (((j['mechanics'] as Map<String, dynamic>?)?['chainGroups']
                    as List<dynamic>?) ??
                const [])
            .map((v) => (v as List<dynamic>).cast<int>())
            .toList(),
    rotatableArrows:
        (((j['mechanics'] as Map<String, dynamic>?)?['rotatableArrows']
                    as List<dynamic>?) ??
                const [])
            .cast<int>(),
  );
}

class _Point {
  const _Point(this.x, this.y);
  final double x, y;
  _Point operator +(_Point p) => _Point(x + p.x, y + p.y);
  _Point operator -(_Point p) => _Point(x - p.x, y - p.y);
  _Point operator *(double scale) => _Point(x * scale, y * scale);
  double dot(_Point p) => x * p.x + y * p.y;
  double cross(_Point p) => x * p.y - y * p.x;
}

abstract final class CollisionGeometry {
  static const clearance = 0.22;

  static (_Point, _Point) _segment(ArrowPiece p) => (
    _Point(p.x.toDouble(), p.y.toDouble()),
    _Point(
      (p.x + p.dx * (p.length - 1)).toDouble(),
      (p.y + p.dy * (p.length - 1)).toDouble(),
    ),
  );

  /// A stone occupies one cell center, not an artificial two-cell arrow.
  /// Check the forward ray from the arrow tip to the board edge.
  static bool stoneBlocksExit(ArrowPiece p, (int, int) stone, int size) {
    final tipX = p.x + p.dx * (p.length - 1);
    final tipY = p.y + p.dy * (p.length - 1);
    final direction = _Point(p.dx.toDouble(), p.dy.toDouble());
    final origin = _Point(tipX.toDouble(), tipY.toDouble());
    final target = _Point(stone.$1.toDouble(), stone.$2.toDouble());
    final delta = target - origin;
    final along = delta.dot(direction);
    if (along <= 0) return false;
    final end = origin + direction * (size * 2.0);
    return _pointDistance(target, origin, end) < clearance;
  }

  static double _pointDistance(_Point p, _Point a, _Point b) {
    final v = b - a;
    final denominator = v.dot(v);
    if (denominator < 1e-12) return math.sqrt((p - a).dot(p - a));
    final t = ((p - a).dot(v) / denominator).clamp(0.0, 1.0);
    final difference = p - (a + v * t);
    return math.sqrt(difference.dot(difference));
  }

  static bool _touches(_Point a, _Point b, _Point c, _Point d) {
    final r = b - a;
    final s = d - c;
    final denominator = r.cross(s);
    if (denominator.abs() > 1e-10) {
      final t = (c - a).cross(s) / denominator;
      final u = (c - a).cross(r) / denominator;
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
    final (a0, a1) = _segment(a);
    final (b0, b1) = _segment(b);
    return _touches(a0, a1, b0, b1);
  }

  static bool exitBlocked(ArrowPiece p, ArrowPiece other, int size) {
    final (tail, head) = _segment(p);
    final (c, d) = _segment(other);
    final direction = _Point(p.dx.toDouble(), p.dy.toDouble());
    return _touches(
      tail,
      head + direction * (size + p.length + 2).toDouble(),
      c,
      d,
    );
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
    final ids = level.pieces.map((piece) => piece.id).toSet();
    if (level.rotatableArrows.toSet().length != level.rotatableArrows.length ||
        level.rotatableArrows.any((id) => !ids.contains(id))) {
      throw FormatException('Invalid rotating arrow in level ${level.id}');
    }
    final chainIds = <int>{};
    for (final group in level.chainGroups) {
      if (group.length != 2 ||
          group[0] == group[1] ||
          group.any((id) => !ids.contains(id) || !chainIds.add(id)) ||
          group.any(
            (id) =>
                level.linkedArrows.containsKey(id) ||
                level.linkedArrows.containsValue(id),
          )) {
        throw FormatException('Invalid chain group in level ${level.id}');
      }
    }
    final occupied = <(int, int)>{};
    for (final piece in level.pieces) {
      occupied.addAll(piece.cells);
    }
    final uniqueStones = <(int, int)>{};
    for (final stone in [...level.stones, ...level.breakableStones]) {
      if (stone.$1 < 0 ||
          stone.$1 >= level.size ||
          stone.$2 < 0 ||
          stone.$2 >= level.size ||
          occupied.contains(stone) ||
          !uniqueStones.add(stone)) {
        throw FormatException('Invalid stone in level ${level.id}');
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
  final Set<int> thawed = {};

  /// One tap cracks a stone, a second tap destroys it.
  final Set<(int, int)> crackedStones = {};
  final Set<(int, int)> destroyedStones = {};
  final Set<int> reversedArrows = {};
  bool canRotate(int id) =>
      level.rotatableArrows.contains(id) &&
      remaining.containsKey(id) &&
      !isFrozen(id);
  bool rotate(int id) {
    if (!canRotate(id)) return false;
    final piece = remaining[id]!;
    remaining[id] = ArrowPiece(
      piece.id,
      piece.x + piece.dx * (piece.length - 1),
      piece.y + piece.dy * (piece.length - 1),
      -piece.dx,
      -piece.dy,
      piece.length,
    );
    if (!reversedArrows.add(id)) reversedArrows.remove(id);
    return true;
  }

  bool isBreakableIntact((int, int) stone) =>
      level.breakableStones.contains(stone) && !destroyedStones.contains(stone);
  bool hitBreakable((int, int) stone) {
    if (!isBreakableIntact(stone)) return false;
    if (!crackedStones.add(stone)) destroyedStones.add(stone);
    return true;
  }

  bool get isComplete => remaining.isEmpty;

  bool isFrozen(int id) =>
      level.frozenArrows.contains(id) && !thawed.contains(id);
  bool thaw(int id) {
    if (!remaining.containsKey(id) || !isFrozen(id)) return false;
    thawed.add(id);
    return true;
  }

  List<int> moveGroup(int id) {
    for (final group in level.chainGroups) {
      if (group.contains(id)) return group;
    }
    return [id];
  }

  bool isChained(int id) => moveGroup(id).length > 1;

  bool _canExit(int id, Set<int> moving) {
    final piece = remaining[id];
    if (piece == null || isFrozen(id)) return false;
    if (id == level.lockedArrow && remaining.containsKey(level.keyArrow))
      return false;
    if (remaining.containsKey(level.linkedArrows[id])) return false;
    if (level.stones.any((stone) => _stoneBlocks(piece, stone))) return false;
    if (level.breakableStones.any(
      (stone) => isBreakableIntact(stone) && _stoneBlocks(piece, stone),
    ))
      return false;
    return !remaining.values.any(
      (other) =>
          !moving.contains(other.id) &&
          CollisionGeometry.exitBlocked(piece, other, level.size),
    );
  }

  bool canMove(int id) {
    if (!remaining.containsKey(id)) return false;
    final moving = moveGroup(id).toSet();
    return moving.every((member) => _canExit(member, moving));
  }

  bool _stoneBlocks(ArrowPiece p, (int, int) stone) {
    return CollisionGeometry.stoneBlocksExit(p, stone, level.size);
  }

  bool remove(int id) {
    if (!canMove(id)) return false;
    for (final member in moveGroup(id)) {
      remaining.remove(member);
      thawed.remove(member);
    }
    return true;
  }

  bool forceRemove(int id) {
    if (!remaining.containsKey(id)) return false;
    for (final member in moveGroup(id)) {
      remaining.remove(member);
      thawed.remove(member);
      reversedArrows.remove(member);
    }
    return true;
  }

  int? firstMovable() {
    for (final piece in remaining.values) {
      if (canMove(piece.id)) return piece.id;
    }
    return null;
  }

  int? firstBlocker(int id) {
    final piece = remaining[id];
    if (piece == null) return null;
    if (id == level.lockedArrow && remaining.containsKey(level.keyArrow))
      return level.keyArrow;
    final linked = level.linkedArrows[id];
    if (remaining.containsKey(linked)) return linked;
    for (final other in remaining.values) {
      if (other.id != id &&
          CollisionGeometry.exitBlocked(piece, other, level.size)) {
        return other.id;
      }
    }
    return null;
  }
}
