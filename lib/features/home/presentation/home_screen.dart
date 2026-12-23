import 'package:okiva/core/config/game_config.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/palette.dart';
import '../../../core/theme/surfaces.dart';
import '../../../core/localization/generated/app_localizations.dart';
import '../../../services/audio_service.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../game/presentation/game_screen.dart';
import '../../progress/presentation/progress_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../help/presentation/how_to_play_screen.dart';
import '../../market/presentation/okiva_market_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float;
  int _level = 1;

  @override
  void initState() {
    super.initState();
    _float = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _initialize();
  }

  Future<void> _initialize() async {
    await GameAudio.instance.init();
    if (!mounted) return;
    await _refresh();
    if (!mounted) return;
    await GameAudio.instance.playTrack('menu.wav');
  }

  Future<void> _refresh() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _level = (prefs.getInt('level') ?? 1)
          .clamp(1, GameConfig.levelCount)
          .toInt();
    });
  }

  Future<void> _play() async {
    await Navigator.of(context)
        .push<void>(MaterialPageRoute(builder: (_) => const GameScreen()));
    if (!mounted) return;
    await GameAudio.instance.playTrack('menu.wav');
    await _refresh();
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final heroHeight = math.min(
              MediaQuery.sizeOf(context).height * 0.32,
              255.0,
            );
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 28),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: math.max(0.0, constraints.maxHeight - 46),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildHeader(),
                    _buildHero(heroHeight),
                    _buildActions(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'FIZOSOFT  /  PLAY',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 2,
            fontWeight: FontWeight.w800,
            color: Surfaces.ink(context),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Surfaces.panel(context),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '✦  $_level / ${GameConfig.levelCount}',
            style: TextStyle(
              color: Surfaces.ink(context),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHero(double height) {
    return Column(
      children: [
        SizedBox(
          height: height,
          child: AnimatedBuilder(
            animation: _float,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, -9 * math.sin(_float.value * math.pi)),
                child: child,
              );
            },
            child: const _HeroArrows(),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'okiva',
          style: TextStyle(
            fontSize: 64,
            height: 1,
            letterSpacing: -3,
            fontWeight: FontWeight.w900,
            color: Surfaces.ink(context),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          AppLocalizations.of(context).subtitle,
          style: TextStyle(
            color: Surfaces.muted(context),
            fontSize: 17,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Column(
      children: [
        PrimaryButton(
          key: const Key('playButton'),
          label: AppLocalizations.of(context).play,
          onPressed: _play,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _settingButton(
                Icons.grid_view_rounded,
                AppLocalizations.of(context).levels,
                () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const LevelsScreen(),
                    ),
                  );
                  if (mounted) await _refresh();
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _settingButton(
                Icons.emoji_events_rounded,
                AppLocalizations.of(context).achievements,
                () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const AchievementsScreen(),
                    ),
                  );
                  if (mounted) await _refresh();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _settingButton(
          Icons.storefront_rounded,
          AppLocalizations.of(context).marketTitle,
          () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => const OkivaMarketScreen(),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        _settingButton(
          Icons.menu_book_rounded,
          AppLocalizations.of(context).howToPlay,
          () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const HowToPlayScreen()),
            );
          },
        ),
        const SizedBox(height: 12),
        _settingButton(
          Icons.tune_rounded,
          AppLocalizations.of(context).settings,
          () async {
            await Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
            );
            if (mounted) await _refresh();
          },
        ),
        const SizedBox(height: 18),
        Text(
          'OKIVA  •  ${GameConfig.levelCount}  •  8',
          textAlign: TextAlign.center,
          style: TextStyle(color: Surfaces.muted(context), fontSize: 12),
        ),
      ],
    );
  }

  Widget _settingButton(IconData icon, String label, VoidCallback action) {
    return Material(
      color: Surfaces.panel(context),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: action,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Palette.violet, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: Surfaces.ink(context),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroArrows extends StatelessWidget {
  const _HeroArrows();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 245,
        height: 245,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFE5DBFF), Color(0xFFD8FAF5)],
                  ),
                  borderRadius: BorderRadius.circular(68),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x227157E8),
                      blurRadius: 32,
                      offset: Offset(0, 16),
                    ),
                  ],
                ),
              ),
            ),
            const Positioned(
              left: 27,
              top: 26,
              child: Icon(
                Icons.north_east_rounded,
                color: Palette.violet,
                size: 128,
              ),
            ),
            const Positioned(
              right: 15,
              bottom: 18,
              child: Icon(
                Icons.south_west_rounded,
                color: Palette.aqua,
                size: 102,
              ),
            ),
            const Positioned(
              right: 23,
              top: 32,
              child: Icon(
                Icons.auto_awesome_rounded,
                color: Palette.yellow,
                size: 36,
              ),
            ),
            const Positioned(
              left: 37,
              bottom: 30,
              child: Icon(Icons.circle, color: Palette.coral, size: 21),
            ),
          ],
        ),
      ),
    );
  }
}
