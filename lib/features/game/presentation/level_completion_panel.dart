import 'package:material_ui/material_ui.dart';

import '../../../core/localization/generated/app_localizations.dart';
import '../../../core/theme/palette.dart';
import '../../../core/theme/surfaces.dart';

int completionStarsForMistakes(int mistakes) {
  if (mistakes < 0) {
    throw ArgumentError.value(mistakes, 'mistakes', 'Must not be negative');
  }
  if (mistakes == 0) return 3;
  if (mistakes <= 2) return 2;
  return 1;
}

class LevelCompletionPanel extends StatefulWidget {
  const LevelCompletionPanel({
    required this.level,
    required this.mistakes,
    required this.reducedMotion,
    required this.isFinalLevel,
    required this.onReplay,
    required this.onMainMenu,
    this.onNextLevel,
    super.key,
  });

  final int level;
  final int mistakes;
  final bool reducedMotion;
  final bool isFinalLevel;
  final VoidCallback? onNextLevel;
  final VoidCallback onReplay;
  final VoidCallback onMainMenu;

  @override
  State<LevelCompletionPanel> createState() => _LevelCompletionPanelState();
}

class _LevelCompletionPanelState extends State<LevelCompletionPanel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entry;
  bool _actionTaken = false;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.reducedMotion ? 140 : 850),
    )..forward();
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  void _run(VoidCallback? action) {
    if (_actionTaken || action == null) return;
    setState(() => _actionTaken = true);
    action();
  }

  Widget _star(int index, int stars) {
    final earned = index < stars;
    final begin = widget.reducedMotion ? 0.0 : .18 + index * .19;
    final end = widget.reducedMotion ? 1.0 : begin + .34;
    final animation = CurvedAnimation(
      parent: _entry,
      curve: Interval(
        begin.clamp(0.0, 1.0),
        end.clamp(0.0, 1.0),
        curve: widget.reducedMotion ? Curves.easeOut : Curves.elasticOut,
      ),
    );
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final progress = animation.value;
        return Opacity(
          opacity: earned ? progress.clamp(0.0, 1.0) : .35,
          child: Transform.scale(
            scale: earned ? .65 + progress * .35 : 1,
            child: Icon(
              earned ? Icons.star_rounded : Icons.star_outline_rounded,
              key: ValueKey('completion-star-$index'),
              size: 48,
              color: earned ? Palette.yellow : Surfaces.muted(context),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stars = completionStarsForMistakes(widget.mistakes);
    final height = MediaQuery.sizeOf(context).height;

    return Positioned.fill(
      key: const ValueKey('level-completion-panel'),
      child: SafeArea(
        child: Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedBuilder(
            animation: _entry,
            builder: (context, child) {
              final progress = _entry.value;
              final entrance = widget.reducedMotion
                  ? Curves.easeOut.transform(progress)
                  : Curves.easeOutBack.transform(progress);
              return Opacity(
                opacity: progress,
                child: Transform.translate(
                  offset: Offset(
                    0,
                    widget.reducedMotion ? 0 : 100 * (1 - entrance),
                  ),
                  child: child,
                ),
              );
            },
            child: Container(
              width: double.infinity,
              constraints: BoxConstraints(
                maxWidth: 520,
                maxHeight: height * .72,
              ),
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
              decoration: BoxDecoration(
                color: Surfaces.panel(context),
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 28,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      l10n.levelCompleteTitle('${widget.level}'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Surfaces.ink(context),
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    if (widget.isFinalLevel) ...[
                      const SizedBox(height: 6),
                      Text(
                        l10n.allLevelsComplete,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Surfaces.muted(context),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: _star(index, stars),
                        );
                      }),
                    ),
                    const SizedBox(height: 16),
                    if (!widget.isFinalLevel)
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: _actionTaken
                              ? null
                              : () => _run(widget.onNextLevel),
                          icon: const Icon(Icons.arrow_forward_rounded),
                          label: Text(l10n.nextLevel),
                        ),
                      ),
                    const SizedBox(height: 4),
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 4,
                      runSpacing: 0,
                      children: [
                        TextButton.icon(
                          onPressed: _actionTaken
                              ? null
                              : () => _run(widget.onReplay),
                          icon: const Icon(Icons.replay_rounded),
                          label: Text(l10n.playAgain),
                        ),
                        TextButton.icon(
                          onPressed: _actionTaken
                              ? null
                              : () => _run(widget.onMainMenu),
                          icon: const Icon(Icons.home_rounded),
                          label: Text(l10n.mainMenu),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
