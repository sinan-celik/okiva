import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/presentation/board_painter.dart';

void main() {
  testWidgets('animation ticks repaint without rebuilding the parent', (
    tester,
  ) async {
    final controller = AnimationController(
      vsync: tester,
      duration: const Duration(milliseconds: 300),
    );
    addTearDown(controller.dispose);
    final game = PuzzleGame(const PuzzleLevel(1, 6, []));
    var builds = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (_) {
            builds++;
            return SizedBox(
              width: 200,
              height: 200,
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: BoardPainter(game, null, null, null, controller, 0),
                ),
              ),
            );
          },
        ),
      ),
    );
    final before = builds;
    controller.forward();
    await tester.pump(const Duration(milliseconds: 100));
    expect(builds, before);
    await tester.pump(const Duration(milliseconds: 300));
    controller.stop();
  });
}
