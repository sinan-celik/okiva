import 'dart:async';

import 'package:okiva/core/config/game_config.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/palette.dart';
import '../../../core/theme/surfaces.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../services/audio_service.dart';
import '../../../services/app_telemetry.dart';
import '../../../services/rewarded_ads.dart';
import '../../../services/admob_rewarded_ads.dart';
import '../../../services/admob_interstitial_ads.dart';
import '../../helpers/domain/help_inventory.dart';
import '../../helpers/domain/help_action_service.dart';
import '../../helpers/domain/achievement_rewards.dart';
import '../domain/game_progress_service.dart';
import '../data/level_repository.dart';
import '../domain/puzzle.dart';
import 'arrow_hit_tester.dart';
import 'board_painter.dart';
import 'level_completion_panel.dart';
import 'level_transition.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    this.repository = const LevelRepository(),
    this.progress = const GameProgressService(),
    this.ads,
    this.initialLevel,
    this.interstitialAfterCompletion,
  });

  final LevelRepository repository;
  final GameProgressService progress;
  final RewardedAds? ads;
  final int? initialLevel;
  final Future<void> Function(int completedLevelCount)?
  interstitialAfterCompletion;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  PuzzleGame? _game;
  HelpInventory? _inventory;
  HelpCard? _activeHelp;
  bool _helpBusy = false;
  bool _reducedMotion = false;
  int _revision = 0;
  int _level = 1;
  int _lives = 7;
  int? _moving;
  int? _blocked;
  int? _highlight;
  bool _loading = true;
  bool _exhausted = false;
  bool _brokeStoneThisLevel = false;
  bool _rotatedThisLevel = false;
  bool _completionHandled = false;
  bool _completionVisible = false;
  bool _levelTransitioning = false;
  int _mistakes = 0;
  int? _completedCount;
  String? _error;
  late final AnimationController _movement;
  late final AnimationController _celebration;

  @override
  void initState() {
    super.initState();
    _movement = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _celebration = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 680),
    );
    GameAudio.instance.playTrack('game.wav');
    unawaited(AppTelemetry.instance.logGameStart());
    AchievementRewards.balanceRevision.addListener(_refreshInventory);
    _initialize();
  }

  Future<void> _initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final inventory = await HelpInventory.load();
    _reducedMotion = prefs.getBool('reducedMotion') ?? false;
    if (!mounted) return;
    setState(() => _inventory = inventory);
    await _load(
      (widget.initialLevel ?? prefs.getInt('level') ?? 1)
          .clamp(1, GameConfig.levelCount)
          .toInt(),
    );
  }

  Future<void> _refreshInventory() async {
    final updated = await HelpInventory.load();
    if (mounted) setState(() => _inventory = updated);
  }

  Future<void> _load(int level, {bool transition = false}) async {
    if (!mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await widget.repository.load(level);
      if (!mounted) return;
      _movement.reset();
      _celebration.reset();
      setState(() {
        _level = level;
        _game = PuzzleGame(data);
        _lives = 7;
        _moving = null;
        _blocked = null;
        _highlight = null;
        _activeHelp = null;
        _revision++;
        _exhausted = false;
        _brokeStoneThisLevel = false;
        _rotatedThisLevel = false;
        _completionHandled = false;
        _completionVisible = false;
        _completedCount = null;
        _mistakes = 0;
        if (!transition) _levelTransitioning = false;
        _loading = false;
      });
      unawaited(AppTelemetry.instance.logLevelStart(level));
      unawaited(_showMechanicTutorial(data));
    } catch (error) {
      if (mounted)
        setState(() {
          _error = '$error';
          _loading = false;
          _levelTransitioning = false;
        });
    }
  }

  Future<void> _showMechanicTutorial(PuzzleLevel level) async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    String? message;
    if (level.breakableStones.isNotEmpty &&
        !(prefs.getBool('tutorial_breakable_v1') ?? false)) {
      await prefs.setBool('tutorial_breakable_v1', true);
      if (!mounted) return;
      message = AppLocalizations.of(context).breakableTutorial;
    } else if (level.rotatableArrows.isNotEmpty &&
        !(prefs.getBool('tutorial_rotating_v1') ?? false)) {
      await prefs.setBool('tutorial_rotating_v1', true);
      if (!mounted) return;
      message = AppLocalizations.of(context).rotatingTutorial;
    }
    if (message != null) {
      final text = message;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted)
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(text), duration: const Duration(seconds: 6)),
          );
      });
    }
  }

  bool get _actionLocked =>
      _loading ||
      _moving != null ||
      _blocked != null ||
      _exhausted ||
      _celebration.isAnimating ||
      _helpBusy ||
      _completionHandled ||
      _levelTransitioning;

  bool get _canLeave =>
      !_levelTransitioning && (!_completionHandled || _completionVisible);

  Future<void> _select(int id) async {
    final game = _game;
    if (game == null || _actionLocked) return;
    if (_activeHelp != null) {
      await _applyHelp(id);
      return;
    }
    if (game.isFrozen(id)) {
      setState(() {
        game.thaw(id);
        _revision++;
        _highlight = id;
      });
      GameAudio.instance.effect('move.wav');
      return;
    }
    if (!game.canMove(id) && game.canRotate(id)) {
      setState(() {
        game.rotate(id);
        _revision++;
        _highlight = id;
        _rotatedThisLevel = true;
      });
      unawaited(widget.progress.recordMechanic(_level, 'rotate'));
      GameAudio.instance.effect('move.wav');
      return;
    }
    if (!game.canMove(id)) {
      GameAudio.instance.effect('blocked.wav');
      setState(() {
        _blocked = id;
        _highlight = null;
      });
      await _movement.animateTo(
        1,
        duration: Duration(milliseconds: _reducedMotion ? 70 : 210),
      );
      if (!mounted) return;
      _movement.reset();
      setState(() {
        _blocked = null;
        _mistakes++;
        if (_level > 20) {
          _lives = math.max(0, _lives - 1);
          _exhausted = _lives == 0;
        }
      });
      if (_exhausted) await _outOfLives();
      return;
    }

    final removedArrowCount = game.moveGroup(id).length;
    GameAudio.instance.effect('move.wav');
    setState(() {
      _moving = id;
      _highlight = null;
    });
    await _movement.animateTo(
      1,
      duration: Duration(milliseconds: _reducedMotion ? 90 : 300),
      curve: Curves.easeInCubic,
    );
    if (!mounted) return;
    game.remove(id); // Atomic removal of all arrows in a synchronized chain.
    _revision++;
    await widget.progress.recordMove(count: removedArrowCount);
    if (!mounted) return;
    _movement.reset();
    setState(() => _moving = null);
    await _checkComplete();
  }

  void _useHelp(HelpCard card) {
    final game = _game;
    final inventory = _inventory;
    if (game == null ||
        inventory == null ||
        _actionLocked ||
        inventory.count(card) <= 0)
      return;
    if (card == HelpCard.hint) {
      _showHint();
      return;
    }
    setState(() {
      _activeHelp = _activeHelp == card ? null : card;
      _highlight = null;
    });
  }

  Future<void> _showHint() async {
    final game = _game;
    if (game == null || _actionLocked) return;
    // Lock before the first await so rapid taps cannot start duplicate actions.
    setState(() => _helpBusy = true);
    try {
      final inventory = await HelpInventory.load();
      if (!mounted || _game != game) return;
      setState(() => _inventory = inventory);
      final result = await HelpActionService.hint(game, inventory);
      if (!mounted || _game != game || !result.applied) return;
      await widget.progress.recordHint();
      if (mounted)
        setState(() {
          _highlight = result.targetId;
          _activeHelp = null;
        });
    } finally {
      if (mounted) setState(() => _helpBusy = false);
    }
  }

  Future<void> _applyHelp(int id) async {
    final game = _game;
    final card = _activeHelp;
    if (game == null || card == null || _actionLocked) return;
    if (!game.remaining.containsKey(id)) return;
    if (card == HelpCard.pathClearer && game.firstBlocker(id) == null) {
      _notify(AppLocalizations.of(context).pathAlreadyClear);
      return;
    }
    setState(() => _helpBusy = true);
    try {
      final inventory = await HelpInventory.load();
      if (!mounted || _game != game) return;
      setState(() => _inventory = inventory);
      final result = await HelpActionService.apply(
        game,
        inventory,
        card,
        id,
        beforeRemove: (removalId) async {
          if (!mounted || _game != game) return;
          GameAudio.instance.effect('move.wav');
          setState(() => _moving = removalId);
          await _movement.animateTo(
            1,
            duration: Duration(milliseconds: _reducedMotion ? 90 : 300),
            curve: Curves.easeInCubic,
          );
        },
      );
      if (!mounted || _game != game || !result.applied) return;
      await widget.progress.recordMove(
        count: game.moveGroup(result.targetId!).length,
      );
      if (!mounted || _game != game) return;
      setState(() {
        _revision++;
        _activeHelp = null;
        _highlight = null;
      });
    } finally {
      if (mounted) {
        _movement.reset();
        setState(() {
          _moving = null;
          _helpBusy = false;
        });
      }
    }
    if (mounted) await _checkComplete();
  }

  void _notify(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _checkComplete() async {
    final game = _game;
    if (game == null || !game.isComplete || _completionHandled) return;
    setState(() => _completionHandled = true);
    GameAudio.instance.effect('win.wav');
    await _celebration.animateTo(
      1,
      duration: Duration(milliseconds: _reducedMotion ? 120 : 700),
    );
    if (!mounted) return;
    int? completedCount;
    if (!GameConfig.adminEnabled) {
      completedCount = await widget.progress.complete(
        _level,
        usedBreakable: _brokeStoneThisLevel,
        usedRotation: _rotatedThisLevel,
      );
    }
    if (!mounted) return;
    setState(() {
      _completedCount = completedCount;
      _completionVisible = true;
    });
  }

  Future<void> _advanceLevel() async {
    if (!_completionVisible ||
        _levelTransitioning ||
        _level >= GameConfig.levelCount) {
      return;
    }
    final nextLevel = _level + 1;
    final completedCount = _completedCount;
    setState(() {
      _completionVisible = false;
      _levelTransitioning = true;
    });
    if (completedCount != null) {
      try {
        final showInterstitial = widget.interstitialAfterCompletion;
        if (showInterstitial == null) {
          await AdMobInterstitialAds.instance.showAfterLevelCompletion(
            completedCount,
          );
        } else {
          await showInterstitial(completedCount);
        }
      } catch (error, stackTrace) {
        debugPrint('Interstitial ad flow failed: $error\n$stackTrace');
      }
    }
    if (!mounted) return;
    await _load(nextLevel, transition: true);
  }

  Future<void> _replayLevel() async {
    if (!_completionVisible || _levelTransitioning) return;
    setState(() {
      _completionVisible = false;
      _levelTransitioning = true;
    });
    await _load(_level);
  }

  void _finishLevelTransition() {
    if (mounted && _levelTransitioning) {
      setState(() => _levelTransitioning = false);
    }
  }

  void _returnToMenu() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) navigator.pop();
  }

  Future<void> _outOfLives() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialog) => AlertDialog(
        title: Text(AppLocalizations.of(context).noLivesTitle),
        content: Text(AppLocalizations.of(context).noLivesBody),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialog);
              _load(_level);
            },
            child: Text(AppLocalizations.of(context).restart),
          ),
          FilledButton(
            onPressed: (widget.ads ?? AdMobRewardedAds.instance).isReady
                ? () async {
                    final earned =
                        await (widget.ads ?? AdMobRewardedAds.instance)
                            .showAndVerifyReward();
                    if (!mounted || !dialog.mounted) return;
                    if (earned) {
                      setState(() {
                        _lives += 3;
                        _exhausted = false;
                      });
                      Navigator.pop(dialog);
                    }
                  }
                : null,
            child: Text(AppLocalizations.of(context).watchAd),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    AchievementRewards.balanceRevision.removeListener(_refreshInventory);
    _movement.dispose();
    _celebration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final game = _game;
    final screen = MediaQuery.sizeOf(context);
    final side = math.min(screen.width - 36, screen.height * .45);
    return PopScope(
      canPop: _canLeave,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    _header(),
                    const SizedBox(height: 14),
                    _instruction(),
                    const Spacer(),
                    if (_loading && game == null)
                      const CircularProgressIndicator(),
                    if (_error != null)
                      Text(_error!, style: TextStyle(color: Palette.coral)),
                    if (_error == null && game != null)
                      Center(
                        child: LevelTransition(
                          level: game.level.id,
                          size: side,
                          reducedMotion: _reducedMotion,
                          onCompleted: _finishLevelTransition,
                          boardBuilder: (arrivalAnimation) => _board(
                            game,
                            side,
                            arrivalAnimation: arrivalAnimation,
                          ),
                        ),
                      ),
                    const Spacer(),
                    _stats(game),
                    const SizedBox(height: 10),
                    _helpBar(),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              if (_activeHelp != null)
                Positioned(
                  left: 18,
                  right: 18,
                  top: 110,
                  child: _activeHelpBanner(),
                ),
              if (_completionVisible) ...[
                const Positioned.fill(
                  child: ModalBarrier(
                    dismissible: false,
                    color: Color(0x66000000),
                  ),
                ),
                LevelCompletionPanel(
                  level: _level,
                  mistakes: _mistakes,
                  reducedMotion: _reducedMotion,
                  isFinalLevel: _level == GameConfig.levelCount,
                  onNextLevel: _level == GameConfig.levelCount
                      ? null
                      : () => unawaited(_advanceLevel()),
                  onReplay: () => unawaited(_replayLevel()),
                  onMainMenu: _returnToMenu,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        _iconButton(
          Icons.arrow_back_rounded,
          _canLeave ? () => Navigator.pop(context) : null,
        ),
        const Spacer(),
        Column(
          children: [
            Text(
              'OKIVA',
              style: TextStyle(
                color: Surfaces.muted(context),
                fontSize: 12,
                letterSpacing: 2,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              "${AppLocalizations.of(context).level} $_level",
              style: TextStyle(
                color: Surfaces.ink(context),
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        const Spacer(),
        _iconButton(
          Icons.refresh_rounded,
          _actionLocked ? null : () => _load(_level),
        ),
      ],
    );
  }

  Widget _iconButton(IconData icon, VoidCallback? action) {
    return Material(
      color: Surfaces.panel(context),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: action,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, color: Palette.navy),
        ),
      ),
    );
  }

  Widget _instruction() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Surfaces.accentPanel(context),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.touch_app_rounded, color: Palette.violet, size: 20),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              AppLocalizations.of(context).instructions,
              style: TextStyle(
                color: Surfaces.ink(context),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _activeHelpBanner() {
    final title = _activeHelp == HelpCard.eraser
        ? AppLocalizations.of(context).eraser
        : AppLocalizations.of(context).clear;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Material(
        color: const Color(0xFFFFF0C8),
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                '$title: ${AppLocalizations.of(context).tapTarget}',
                style: TextStyle(
                  color: Surfaces.ink(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _activeHelp = null),
              child: Text(AppLocalizations.of(context).cancel),
            ),
          ],
        ),
      ),
    );
  }

  Widget _board(
    PuzzleGame game,
    double side, {
    Animation<double>? arrivalAnimation,
  }) {
    final board = Listener(
      key: const ValueKey('game-board'),
      behavior: HitTestBehavior.opaque,
      onPointerDown: (event) {
        final cell = side / game.level.size;
        final stone = (
          event.localPosition.dx ~/ cell,
          event.localPosition.dy ~/ cell,
        );
        final center = Offset((stone.$1 + .5) * cell, (stone.$2 + .5) * cell);
        if (!_actionLocked &&
            _activeHelp == null &&
            game.isBreakableIntact(stone) &&
            (event.localPosition - center).distance < cell * .40) {
          final wasCracked = game.crackedStones.contains(stone);
          setState(() {
            game.hitBreakable(stone);
            _revision++;
          });
          if (wasCracked && game.destroyedStones.contains(stone)) {
            _brokeStoneThisLevel = true;
            unawaited(widget.progress.recordMechanic(_level, 'break'));
          }
          GameAudio.instance.effect('move.wav');
        } else {
          final id = ArrowHitTester.hit(game, event.localPosition, side);
          if (id != null) _select(id);
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              painter: BoardPainter(
                game,
                _moving,
                _blocked,
                _highlight,
                _movement,
                _revision,
                arrivalAnimation: arrivalAnimation,
              ),
            ),
          ),
          if (!_reducedMotion)
            IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(painter: CelebrationPainter(_celebration)),
              ),
            ),
        ],
      ),
    );
    return AnimatedBuilder(
      animation: _celebration,
      child: board,
      builder: (context, child) {
        if (!_completionHandled || !_celebration.isAnimating) return child!;
        final progress = _celebration.value;
        if (_reducedMotion) {
          final opacity = 1 - math.sin(progress * math.pi) * .32;
          return Opacity(opacity: opacity, child: child);
        }
        final scale =
            1 + math.sin(progress * math.pi * 6) * .035 * (1 - progress);
        return Transform.scale(scale: scale, child: child);
      },
    );
  }

  Widget _stats(PuzzleGame? game) {
    return Row(
      children: [
        Expanded(
          child: _stat(
            AppLocalizations.of(context).remaining,
            '${game?.remaining.length ?? 0}',
            Palette.aqua,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _stat(
            AppLocalizations.of(context).lives,
            _level <= 20 ? '∞' : '$_lives / 7',
            Palette.coral,
          ),
        ),
      ],
    );
  }

  Widget _stat(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Surfaces.panel(context),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              letterSpacing: 1,
              color: Surfaces.muted(context),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              color: color,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }

  Widget _helpBar() {
    final inventory = _inventory;
    return Row(
      children: [
        _helpButton(
          '💡',
          AppLocalizations.of(context).hint,
          HelpCard.hint,
          inventory,
        ),
        const SizedBox(width: 7),
        _helpButton(
          '🪄',
          AppLocalizations.of(context).eraser,
          HelpCard.eraser,
          inventory,
        ),
        const SizedBox(width: 7),
        _helpButton(
          '↗',
          AppLocalizations.of(context).clear,
          HelpCard.pathClearer,
          inventory,
        ),
      ],
    );
  }

  Widget _helpButton(
    String symbol,
    String label,
    HelpCard card,
    HelpInventory? inventory,
  ) {
    final count = inventory?.count(card) ?? 0;
    return Expanded(
      child: Material(
        color: _activeHelp == card ? Palette.lilac : Colors.white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: count > 0 && !_actionLocked ? () => _useHelp(card) : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
            child: Column(
              children: [
                Text(symbol, style: TextStyle(fontSize: 21)),
                const SizedBox(height: 3),
                Text(
                  '$label ×$count',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: Surfaces.ink(context),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
