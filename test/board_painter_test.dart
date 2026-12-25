import 'dart:ui' as ui;

import 'package:flutter/animation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/presentation/board_painter.dart';

void main() {
  test('in-place game mutations trigger a repaint via revision', () {
    final game = PuzzleGame(
      const PuzzleLevel(1, 6, [ArrowPiece(1, 1, 1, 1, 0, 2)]),
    );
    final before = BoardPainter(
      game,
      null,
      null,
      null,
      const AlwaysStoppedAnimation<double>(0),
      1,
    );
    game.forceRemove(1);
    final after = BoardPainter(
      game,
      null,
      null,
      null,
      const AlwaysStoppedAnimation<double>(0),
      2,
    );
    expect(after.shouldRepaint(before), true);
  });

  test('synchronized pair connector paints visible blue dashes', () async {
    final game = PuzzleGame(
      const PuzzleLevel(
        1,
        6,
        [
          ArrowPiece(1, 0, 1, 1, 0, 2),
          ArrowPiece(2, 0, 4, 1, 0, 2),
          ArrowPiece(3, 4, 0, 0, 1, 2),
          ArrowPiece(4, 4, 4, 0, 1, 2),
        ],
        chainGroups: [
          [1, 2],
          [3, 4],
        ],
      ),
    );
    final painter = BoardPainter(
      game,
      null,
      null,
      null,
      const AlwaysStoppedAnimation<double>(0),
      0,
    );
    final recorder = ui.PictureRecorder();
    painter.paint(ui.Canvas(recorder), const Size(240, 240));
    final image = await recorder.endRecording().toImage(240, 240);
    final pixels = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    expect(pixels, isNotNull);

    List<int> rgbaAt(int x, int y) {
      final offset = (y * 240 + x) * 4;
      return [
        pixels!.getUint8(offset),
        pixels.getUint8(offset + 1),
        pixels.getUint8(offset + 2),
        pixels.getUint8(offset + 3),
      ];
    }

    final dash = rgbaAt(40, 74);
    final gap = rgbaAt(40, 69);
    final secondGroupDash = rgbaAt(180, 54);
    expect(dash[0], lessThan(100));
    expect(dash[2], greaterThan(180));
    expect(gap[0], greaterThan(200));
    expect(secondGroupDash[0], greaterThan(180));
    expect(secondGroupDash[1], greaterThan(100));
    expect(secondGroupDash[2], lessThan(50));
    image.dispose();
  });

  test('both synchronized arrows paint a chain marker', () async {
    final game = PuzzleGame(
      const PuzzleLevel(
        1,
        6,
        [ArrowPiece(1, 1, 1, 1, 0, 2), ArrowPiece(2, 1, 3, 1, 0, 2)],
        chainGroups: [
          [1, 2],
        ],
      ),
    );
    final painter = BoardPainter(
      game,
      null,
      null,
      null,
      const AlwaysStoppedAnimation<double>(0),
      0,
    );
    final recorder = ui.PictureRecorder();
    painter.paint(ui.Canvas(recorder), const Size(240, 240));
    final image = await recorder.endRecording().toImage(240, 240);
    final pixels = (await image.toByteData(
      format: ui.ImageByteFormat.rawRgba,
    ))!;

    int darkPixelCount(int centerX, int centerY) {
      var count = 0;
      for (var y = centerY - 10; y <= centerY + 10; y++) {
        for (var x = centerX - 10; x <= centerX + 10; x++) {
          final offset = (y * 240 + x) * 4;
          if (pixels.getUint8(offset) < 180 &&
              pixels.getUint8(offset + 1) < 180 &&
              pixels.getUint8(offset + 2) < 180) {
            count++;
          }
        }
      }
      return count;
    }

    expect(darkPixelCount(60, 60), greaterThan(0));
    expect(darkPixelCount(60, 140), greaterThan(0));
    image.dispose();
  });
}
