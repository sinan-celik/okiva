import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:okiva/core/localization/generated/app_localizations.dart';
import 'package:okiva/core/localization/localization_delegates.dart';
import 'package:okiva/features/game/presentation/arrow_hit_tester.dart';
import 'package:okiva/features/game/presentation/board_painter.dart';
import 'package:okiva/features/game/presentation/game_screen.dart';
import 'package:okiva/services/audio_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'level 1001 removes a synchronized pair from either tap',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'musicEnabled': false,
        'effectsEnabled': false,
      });
      await GameAudio.instance.init();
      final boardFinder = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is BoardPainter,
      );
      for (final memberIndex in [0, 1]) {
        final key = ValueKey('chain-member-$memberIndex');
        await tester.pumpWidget(MaterialApp(
          localizationsDelegates: okivaLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GameScreen(key: key, initialLevel: 1001),
        ));
        for (var frame = 0;
            frame < 100 && boardFinder.evaluate().isEmpty;
            frame++) {
          await tester.pump(const Duration(milliseconds: 50));
        }
        expect(boardFinder, findsOneWidget);

        final boardRect = tester.getRect(boardFinder);
        final painter =
            tester.widget<CustomPaint>(boardFinder).painter! as BoardPainter;
        final group = painter.game.level.chainGroups.single;
        final selectedId = group[memberIndex];
        final selectedArrow = painter.game.remaining[selectedId]!;
        final cell = boardRect.width / painter.game.level.size;
        final tap = Offset(
          boardRect.left +
              (selectedArrow.x +
                      selectedArrow.dx * (selectedArrow.length - 1) / 2 +
                      .5) *
                  cell,
          boardRect.top +
              (selectedArrow.y +
                      selectedArrow.dy * (selectedArrow.length - 1) / 2 +
                      .5) *
                  cell,
        );

        expect(painter.game.canMove(selectedId), isTrue);
        expect(
          ArrowHitTester.hit(
              painter.game, tap - boardRect.topLeft, boardRect.width),
          selectedId,
        );
        await tester.tapAt(tap);

        var moved = false;
        for (var frame = 0; frame < 100 && !moved; frame++) {
          await tester.pump(const Duration(milliseconds: 50));
          final current =
              tester.widget<CustomPaint>(boardFinder).painter! as BoardPainter;
          moved = !current.game.remaining.containsKey(group.first) &&
              !current.game.remaining.containsKey(group.last);
        }
        expect(moved, isTrue,
            reason: 'Both chain members should leave together after tapping '
                'member $selectedId.');
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );
}
