import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Small, optional audio layer. Errors never block puzzle input.
class GameAudio with WidgetsBindingObserver {
  GameAudio._();
  static final GameAudio instance = GameAudio._();
  final AudioPlayer _music = AudioPlayer();
  final List<AudioPlayer> _effects = List.generate(3, (_) => AudioPlayer());
  bool musicEnabled = true;
  bool effectsEnabled = true;
  bool _initialized = false;
  String _track = 'menu.wav';
  int _generation = 0;
  int _nextEffect = 0;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    WidgetsBinding.instance.addObserver(this);
    final prefs = await SharedPreferences.getInstance();
    musicEnabled = prefs.getBool('musicEnabled') ?? true;
    effectsEnabled = prefs.getBool('effectsEnabled') ?? true;
    try {
      await _music.setReleaseMode(ReleaseMode.loop);
      await _music.setVolume(0.35);
      for (final player in _effects) {
        await player.setReleaseMode(ReleaseMode.stop);
        await player.setVolume(0.55);
      }
    } catch (_) {
      /* Audio is noncritical. */
    }
  }

  Future<void> playTrack(String name) async {
    _track = name;
    final generation = ++_generation;
    try {
      await _music.stop();
      if (generation != _generation || !musicEnabled) return;
      await _music.play(AssetSource('audio/$name'));
    } catch (_) {
      /* Continue silently on unsupported audio devices. */
    }
  }

  Future<void> toggleMusic() async {
    musicEnabled = !musicEnabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('musicEnabled', musicEnabled);
    await playTrack(_track);
  }

  Future<void> toggleEffects() async {
    effectsEnabled = !effectsEnabled;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('effectsEnabled', effectsEnabled);
    if (!effectsEnabled) {
      for (final player in _effects) {
        await player.stop();
      }
    }
  }

  Future<void> effect(String name) async {
    if (!effectsEnabled) return;
    final player = _effects[_nextEffect++ % _effects.length];
    try {
      await player.stop();
      await player.play(AssetSource('audio/$name'));
    } catch (_) {
      /* Gameplay always continues. */
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (musicEnabled) {
        playTrack(_track);
      }
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.detached) {
      ++_generation;
      _music.pause();
      for (final player in _effects) {
        player.stop();
      }
    }
  }

  Future<void> dispose() async {
    WidgetsBinding.instance.removeObserver(this);
    await _music.dispose();
    for (final player in _effects) {
      await player.dispose();
    }
  }
}
