import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/palette.dart';
import '../domain/puzzle.dart';

class BoardPainter extends CustomPainter {
  BoardPainter(
    this.game,
    this.movingId,
    this.blockedId,
    this.highlightId,
    this.animation,
    this.revision, {
    this.arrivalAnimation,
  }) : super(
         repaint: Listenable.merge([
           animation,
           if (arrivalAnimation != null) arrivalAnimation,
         ]),
       );
  final PuzzleGame game;
  final int? movingId, blockedId, highlightId;
  final Animation<double> animation;
  final Animation<double>? arrivalAnimation;
  double get progress => animation.value;
  final int revision;

  @override
  void paint(Canvas canvas, Size size) {
    final cell = size.width / game.level.size;
    final board = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(24),
    );
    canvas.drawRRect(board, Paint()..color = Colors.white);
    final grid = Paint()
      ..color = const Color(0xFFEFF2FC)
      ..strokeWidth = 1;
    for (var i = 1; i < game.level.size; i++) {
      final v = cell * i;
      canvas.drawLine(Offset(v, 0), Offset(v, size.height), grid);
      canvas.drawLine(Offset(0, v), Offset(size.width, v), grid);
    }
    canvas.save();
    canvas.clipRRect(board);
    // Fixed stones are board cells and remain visible after arrows move.
    for (final stone in game.level.stones) {
      final center = Offset((stone.$1 + .5) * cell, (stone.$2 + .5) * cell);
      final block = RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: cell * .70, height: cell * .70),
        Radius.circular(cell * .16),
      );
      canvas.drawRRect(block, Paint()..color = const Color(0xFF526075));
      canvas.drawCircle(
        center - Offset(cell * .10, cell * .11),
        cell * .075,
        Paint()..color = const Color(0xFF9CA8B8),
      );
    }
    for (final stone in game.level.breakableStones) {
      if (!game.isBreakableIntact(stone)) continue;
      final center = Offset((stone.$1 + .5) * cell, (stone.$2 + .5) * cell);
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: cell * .72, height: cell * .72),
        Radius.circular(cell * .12),
      );
      canvas.drawRRect(rect, Paint()..color = const Color(0xFFB77952));
      if (game.crackedStones.contains(stone)) {
        final crack = Paint()
          ..color = Colors.white
          ..strokeWidth = cell * .055
          ..style = PaintingStyle.stroke;
        final a = center - Offset(cell * .16, cell * .24);
        canvas.drawLine(a, center + Offset(cell * .07, 0), crack);
        canvas.drawLine(
          center + Offset(cell * .07, 0),
          center - Offset(cell * .05, -cell * .23),
          crack,
        );
      }
    }
    // Animated dashed links: one group is blue, the next amber.
    for (var index = 0; index < game.level.chainGroups.length; index++) {
      final group = game.level.chainGroups[index];
      if (!group.every(game.remaining.containsKey)) continue;
      final p = game.remaining[group[0]]!;
      final q = game.remaining[group[1]]!;
      final color = index.isEven
          ? const Color(0xFF1685ED)
          : const Color(0xFFE6A600);
      Offset center(ArrowPiece a) => Offset(
        (a.x + a.dx * (a.length - 1) / 2 + .5) * cell,
        (a.y + a.dy * (a.length - 1) / 2 + .5) * cell,
      );
      final from = center(p);
      final to = center(q);
      final delta = to - from;
      final length = delta.distance;
      if (length < 1) continue;
      final unit = delta / length;
      final dash = cell * .15;
      final phase = progress * (dash * 2);
      final pen = Paint()
        ..color = color.withAlpha(210)
        ..strokeWidth = cell * .07
        ..strokeCap = StrokeCap.round;
      for (double pos = -dash * 2 + phase; pos < length; pos += dash * 2) {
        final a = pos.clamp(0.0, length).toDouble();
        final b = (pos + dash).clamp(0.0, length).toDouble();
        if (b > a) canvas.drawLine(from + unit * a, from + unit * b, pen);
      }
    }
    final arrows = game.remaining.values.toList(growable: false);
    for (var arrowIndex = 0; arrowIndex < arrows.length; arrowIndex++) {
      final p = arrows[arrowIndex];
      final arrival = arrivalAnimation;
      if (arrival != null) {
        final start = arrows.length <= 1
            ? 0.0
            : arrowIndex / arrows.length * .45;
        final localProgress = ((arrival.value - start) / (1 - start)).clamp(
          0.0,
          1.0,
        );
        final drop = Curves.bounceOut.transform(localProgress);
        canvas.save();
        canvas.translate(0, -cell * 1.25 * (1 - drop));
      }
      final groupIndex = game.level.chainGroups.indexWhere(
        (g) => g.contains(p.id),
      );
      final color = groupIndex >= 0
          ? (groupIndex.isEven
                ? const Color(0xFF1685ED)
                : const Color(0xFFE6A600))
          : p.id == blockedId
          ? Palette.coral
          : p.id == highlightId
          ? Palette.yellow
          : p.id % 3 == 0
          ? Palette.aqua
          : p.id.isEven
          ? Palette.violet
          : Palette.navy;
      final start = Offset((p.x + .5) * cell, (p.y + .5) * cell);
      final direction = Offset(p.dx.toDouble(), p.dy.toDouble());
      final distance =
          movingId != null && game.moveGroup(movingId!).contains(p.id)
          ? Curves.easeInCubic.transform(progress) *
                (game.level.size + p.length + 2) *
                cell
          : 0.0;
      final wobble =
          blockedId != null && game.moveGroup(blockedId!).contains(p.id)
          ? math.sin(progress * math.pi * 5) * (1 - progress) * cell * .12
          : 0.0;
      final a =
          start +
          direction * distance +
          Offset(-direction.dy, direction.dx) * wobble;
      final b = a + direction * ((p.length - 1) * cell);
      if (game.level.rotatableArrows.contains(p.id)) {
        canvas.drawCircle(
          a,
          cell * .23,
          Paint()..color = const Color(0xFFFDAD40),
        );
      }
      final paint = Paint()
        ..color = color
        ..strokeWidth = cell * .22
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      canvas.drawLine(a, b, paint);
      final angle = math.atan2(direction.dy, direction.dx);
      final tip = b + Offset(math.cos(angle), math.sin(angle)) * (cell * .15);
      final wing = cell * .29;
      final arrow = Path()
        ..moveTo(
          tip.dx - wing * math.cos(angle - math.pi / 5),
          tip.dy - wing * math.sin(angle - math.pi / 5),
        )
        ..lineTo(tip.dx, tip.dy)
        ..lineTo(
          tip.dx - wing * math.cos(angle + math.pi / 5),
          tip.dy - wing * math.sin(angle + math.pi / 5),
        );
      canvas.drawPath(arrow, paint);
      if (game.isChained(p.id)) {
        _drawMarker(canvas, '⛓', a, cell);
      }
      if (game.isFrozen(p.id) ||
          game.level.linkedArrows.containsKey(p.id) ||
          p.id == game.level.keyArrow ||
          (p.id == game.level.lockedArrow &&
              game.remaining.containsKey(game.level.keyArrow))) {
        final marker = game.isFrozen(p.id)
            ? '❄'
            : p.id == game.level.keyArrow
            ? '🔑'
            : game.level.linkedArrows.containsKey(p.id)
            ? '⛓'
            : '🔒';
        final markerCenter = game.isChained(p.id)
            ? a + Offset(cell * .24, cell * .24)
            : a;
        _drawMarker(canvas, marker, markerCenter, cell);
      }
      if (arrival != null) canvas.restore();
    }
    canvas.restore();
  }

  void _drawMarker(Canvas canvas, String marker, Offset center, double cell) {
    final tp = TextPainter(
      text: TextSpan(
        text: marker,
        style: TextStyle(
          fontSize: cell * .36,
          color: Colors.white,
          shadows: const [Shadow(color: Colors.black87, blurRadius: 3)],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant BoardPainter old) =>
      old.game != game ||
      old.movingId != movingId ||
      old.blockedId != blockedId ||
      old.highlightId != highlightId ||
      old.animation != animation ||
      old.arrivalAnimation != arrivalAnimation ||
      old.revision != revision;
}

class CelebrationPainter extends CustomPainter {
  CelebrationPainter(this.animation) : super(repaint: animation);
  final Animation<double> animation;
  double get progress => animation.value;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final center = Offset(size.width / 2, size.height / 2);
    const colors = [
      Palette.violet,
      Palette.coral,
      Palette.aqua,
      Palette.yellow,
    ];
    final fade = (1 - progress).clamp(0.0, 1.0);
    for (var i = 0; i < 24; i++) {
      final angle = i * math.pi * 2 / 24;
      final distance =
          size.width *
          (.1 + (i % 5) * .025) *
          Curves.easeOutCubic.transform(progress);
      final point =
          center + Offset(math.cos(angle), math.sin(angle)) * distance;
      canvas.drawCircle(
        point,
        size.width * .012 * fade,
        Paint()
          ..color = colors[i % colors.length].withAlpha((fade * 255).round()),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CelebrationPainter old) =>
      old.animation != animation;
}
