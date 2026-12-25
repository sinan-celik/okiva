import 'package:material_ui/material_ui.dart';

typedef LevelBoardBuilder = Widget Function(
  Animation<double>? arrivalAnimation,
);

class LevelTransition extends StatefulWidget {
  const LevelTransition({
    required this.level,
    required this.size,
    required this.reducedMotion,
    required this.boardBuilder,
    required this.onCompleted,
    super.key,
  });

  final int level;
  final double size;
  final bool reducedMotion;
  final LevelBoardBuilder boardBuilder;
  final VoidCallback onCompleted;

  @override
  State<LevelTransition> createState() => _LevelTransitionState();
}

class _LevelTransitionState extends State<LevelTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _transition;
  Widget? _outgoingBoard;

  @override
  void initState() {
    super.initState();
    _transition = AnimationController(
      vsync: this,
      value: 1,
      duration: Duration(milliseconds: widget.reducedMotion ? 150 : 500),
    )..addStatusListener(_handleStatus);
  }

  @override
  void didUpdateWidget(covariant LevelTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.level == widget.level) return;
    _outgoingBoard = oldWidget.boardBuilder(null);
    _transition.duration = Duration(
      milliseconds: widget.reducedMotion ? 150 : 500,
    );
    _transition.forward(from: 0);
  }

  void _handleStatus(AnimationStatus status) {
    if (status != AnimationStatus.completed || _outgoingBoard == null) return;
    setState(() => _outgoingBoard = null);
    widget.onCompleted();
  }

  @override
  void dispose() {
    _transition
      ..removeStatusListener(_handleStatus)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: widget.size,
      child: AnimatedBuilder(
        animation: _transition,
        builder: (context, _) {
          final progress = Curves.easeInOutCubic.transform(_transition.value);
          final incoming = widget.boardBuilder(
            widget.reducedMotion || _outgoingBoard == null ? null : _transition,
          );
          final outgoing = _outgoingBoard;
          if (outgoing == null) return incoming;

          if (widget.reducedMotion) {
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Opacity(
                    key: const ValueKey('level-transition-fade-old'),
                    opacity: 1 - progress,
                    child: outgoing,
                  ),
                ),
                Positioned.fill(
                  child: Opacity(opacity: progress, child: incoming),
                ),
              ],
            );
          }

          return Stack(
            clipBehavior: Clip.hardEdge,
            fit: StackFit.expand,
            children: [
              Positioned.fill(child: incoming),
              Positioned.fill(
                child: Transform.translate(
                  key: const ValueKey('level-transition-slide-old'),
                  offset: Offset(-widget.size * progress, 0),
                  child: outgoing,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
