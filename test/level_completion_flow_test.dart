import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:okiva/core/config/game_config.dart';
import 'package:okiva/core/localization/generated/app_localizations.dart';
import 'package:okiva/core/localization/localization_delegates.dart';
import 'package:okiva/features/game/data/level_repository.dart';
import 'package:okiva/features/game/domain/game_progress_service.dart';
import 'package:okiva/features/game/domain/puzzle.dart';
import 'package:okiva/features/game/presentation/board_painter.dart';
import 'package:okiva/features/game/presentation/game_screen.dart';
import 'package:okiva/features/game/presentation/level_completion_panel.dart';
import 'package:okiva/features/game/presentation/level_transition.dart';
import 'package:okiva/services/audio_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('result stars reflect mistakes in the current attempt', (
    tester,
  ) async {
    for (final testCase in [
      (mistakes: 0, stars: 3),
      (mistakes: 1, stars: 2),
      (mistakes: 2, stars: 2),
      (mistakes: 3, stars: 1),
    ]) {
      await tester.pumpWidget(
        _localized(
          LevelCompletionPanel(
            key: ValueKey(testCase.mistakes),
            level: 8,
            mistakes: testCase.mistakes,
            reducedMotion: false,
            isFinalLevel: false,
            onNextLevel: () {},
            onReplay: () {},
            onMainMenu: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byIcon(Icons.star_rounded),
        findsNWidgets(testCase.stars),
        reason: '${testCase.mistakes} mistakes',
      );
    }
  });

  testWidgets('next-level double tap saves and advances only once', (
    tester,
  ) async {
    final events = <String>[];
    final repository = _MemoryLevelRepository(events);
    final progress = _RecordingProgress(events);
    await _pumpGame(
      tester,
      repository: repository,
      progress: progress,
      interstitialAfterCompletion: (count) async {
        events.add('ad:$count');
      },
    );

    await _completeCurrentLevel(tester);
    expect(progress.completionCalls, 1);
    expect(events, isNot(contains(startsWith('ad:'))));
    final nextButton = find.text('Sonraki Bölüm');
    final center = tester.getCenter(nextButton);
    await tester.tapAt(center);
    await tester.pump();
    await tester.tapAt(center);
    await tester.pumpAndSettle();

    expect(repository.loadedLevels, [1, 2]);
    expect(progress.completionCalls, 1);
    expect(find.text('Bölüm 2'), findsOneWidget);
    expect(events.indexOf('saved:1'), lessThan(events.indexOf('ad:1')));
    expect(events.indexOf('ad:1'), lessThan(events.indexOf('loaded:2')));
  });

  testWidgets(
    'mistakes affect stars even when early levels have unlimited lives',
    (tester) async {
      final events = <String>[];
      final repository = _MemoryLevelRepository(
        events,
        blockedFirstArrow: true,
      );
      await _pumpGame(
        tester,
        repository: repository,
        progress: _RecordingProgress(events),
      );

      await _tapArrowAt(tester, .5, 2.5);
      await _tapArrowAt(tester, 3.5, 2.5);
      await _tapArrowAt(tester, .5, 2.5);

      expect(find.byIcon(Icons.star_rounded), findsNWidgets(2));
    },
  );

  testWidgets('the final level has no next action and can be replayed', (
    tester,
  ) async {
    final events = <String>[];
    final repository = _MemoryLevelRepository(events);
    final progress = _RecordingProgress(events);
    await _pumpGame(
      tester,
      initialLevel: GameConfig.levelCount,
      repository: repository,
      progress: progress,
    );

    await _completeCurrentLevel(tester);

    expect(find.text('Tüm Bölümler Tamamlandı'), findsOneWidget);
    expect(find.text('Sonraki Bölüm'), findsNothing);
    expect(repository.loadedLevels, [GameConfig.levelCount]);

    await tester.tap(find.text('Tekrar Oyna'));
    await tester.pumpAndSettle();
    expect(repository.loadedLevels, [
      GameConfig.levelCount,
      GameConfig.levelCount,
    ]);
    expect(progress.completionCalls, 1);
  });

  testWidgets(
    'reduced motion fades between levels without particles or slide',
    (tester) async {
      SharedPreferences.setMockInitialValues({'reducedMotion': true});
      final events = <String>[];
      final repository = _MemoryLevelRepository(events);
      final progress = _RecordingProgress(events);
      await _pumpGame(
        tester,
        repository: repository,
        progress: progress,
        reducedMotion: true,
      );
      await _completeCurrentLevel(tester);

      expect(find.byType(CelebrationPainter), findsNothing);
      final nextButton = find.text('Sonraki Bölüm');
      await tester.tap(nextButton);
      await tester.pump();

      expect(
        find.byKey(const ValueKey('level-transition-fade-old')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('level-transition-slide-old')),
        findsNothing,
      );
      expect(find.byType(CelebrationPainter), findsNothing);
      await tester.pumpAndSettle();
    },
  );

  testWidgets('completion panel fits a compact screen without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _localized(
        LevelCompletionPanel(
          level: 1500,
          mistakes: 2,
          reducedMotion: false,
          isFinalLevel: true,
          onReplay: () {},
          onMainMenu: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('reduced-motion level transition uses a short fade', (
    tester,
  ) async {
    var level = 1;
    var completedTransitions = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LevelTransition(
                  level: level,
                  size: 180,
                  reducedMotion: true,
                  onCompleted: () => completedTransitions++,
                  boardBuilder: (_) => ColoredBox(
                    key: ValueKey('board-$level'),
                    color: level == 1 ? Colors.blue : Colors.green,
                  ),
                ),
                TextButton(
                  onPressed: () => setState(() => level++),
                  child: const Text('change'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('change'));
    await tester.pump();

    expect(
      find.byKey(const ValueKey('level-transition-fade-old')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('level-transition-slide-old')),
      findsNothing,
    );
    await tester.pumpAndSettle();
    expect(completedTransitions, 1);
  });
}

Widget _localized(Widget child) => MaterialApp(
  locale: const Locale('tr'),
  localizationsDelegates: okivaLocalizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: Stack(children: [child])),
);

Future<void> _pumpGame(
  WidgetTester tester, {
  int initialLevel = 1,
  bool reducedMotion = false,
  required _MemoryLevelRepository repository,
  required _RecordingProgress progress,
  Future<void> Function(int completedLevelCount)? interstitialAfterCompletion,
}) async {
  SharedPreferences.setMockInitialValues({'reducedMotion': reducedMotion});
  GameAudio.instance
    ..musicEnabled = false
    ..effectsEnabled = false;
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('tr'),
      localizationsDelegates: okivaLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: GameScreen(
        initialLevel: initialLevel,
        repository: repository,
        progress: progress,
        interstitialAfterCompletion: interstitialAfterCompletion,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _completeCurrentLevel(WidgetTester tester) =>
    _tapArrowAt(tester, 1.5, 1.5);

Future<void> _tapArrowAt(
  WidgetTester tester,
  double cellX,
  double cellY,
) async {
  final board = tester.renderObject<RenderBox>(
    find.byKey(const ValueKey('game-board')),
  );
  final point = board.localToGlobal(
    Offset(board.size.width * cellX / 6, board.size.height * cellY / 6),
  );
  await tester.tapAt(point);
  await tester.pumpAndSettle();
}

class _MemoryLevelRepository extends LevelRepository {
  _MemoryLevelRepository(this.events, {this.blockedFirstArrow = false});

  final List<String> events;
  final bool blockedFirstArrow;
  final loadedLevels = <int>[];

  @override
  Future<PuzzleLevel> load(int level) async {
    loadedLevels.add(level);
    events.add('loaded:$level');
    return PuzzleLevel(
      level,
      6,
      blockedFirstArrow
          ? const [ArrowPiece(1, 0, 2, 1, 0, 2), ArrowPiece(2, 3, 2, 1, 0, 2)]
          : const [ArrowPiece(1, 1, 1, 1, 0, 2)],
    );
  }
}

class _RecordingProgress extends GameProgressService {
  _RecordingProgress(this.events);

  final List<String> events;
  int completionCalls = 0;

  @override
  Future<void> recordMove({int count = 1}) async {}

  @override
  Future<void> recordHint() async {}

  @override
  Future<void> recordMechanic(int level, String mechanic) async {}

  @override
  Future<int> complete(
    int level, {
    required bool usedBreakable,
    required bool usedRotation,
  }) async {
    completionCalls++;
    events.add('saved:$level');
    return completionCalls;
  }
}
