import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:games_services/games_services.dart';

/// No credentials are embedded. PGS project ID and achievement IDs are
/// configured in Play Console and supplied as compile-time public values.
abstract final class PlayGamesConfig {
  static const enabled = bool.fromEnvironment(
    'PLAY_GAMES_ENABLED',
    defaultValue: false,
  );
  static const achievementIds = <int, String>{
    1: String.fromEnvironment('PGS_ACH_1'),
    25: String.fromEnvironment('PGS_ACH_25'),
    50: String.fromEnvironment('PGS_ACH_50'),
    100: String.fromEnvironment('PGS_ACH_100'),
    150: String.fromEnvironment('PGS_ACH_150'),
    250: String.fromEnvironment('PGS_ACH_250'),
    400: String.fromEnvironment('PGS_ACH_400'),
    600: String.fromEnvironment('PGS_ACH_600'),
    750: String.fromEnvironment('PGS_ACH_750'),
    900: String.fromEnvironment('PGS_ACH_900'),
  };
  static const mechanicAchievementIds = <String, String>{
    'break': String.fromEnvironment('PGS_ACH_BREAK'),
    'rotate': String.fromEnvironment('PGS_ACH_ROTATE'),
    'combo': String.fromEnvironment('PGS_ACH_COMBO'),
  };
  static bool get available => enabled && !kIsWeb && Platform.isAndroid;
}

abstract class PlayGamesGateway {
  Future<bool> signIn();
  Future<void> syncCompleted(int completedCount);
  Future<void> syncMechanics(int broken, int rotated, int combos);
  Future<bool> showAchievements();
}

/// Does not throw into the game loop. Failed sync is retried next completion.
class GooglePlayGamesGateway implements PlayGamesGateway {
  GooglePlayGamesGateway._();
  static final instance = GooglePlayGamesGateway._();

  @override
  Future<bool> signIn() async {
    if (!PlayGamesConfig.available) return false;
    try {
      await GameAuth.signIn();
      return await GameAuth.isSignedIn;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> syncCompleted(int completedCount) async {
    if (!PlayGamesConfig.available) return;
    try {
      if (!await GameAuth.isSignedIn) return;
      for (final entry in PlayGamesConfig.achievementIds.entries) {
        if (completedCount >= entry.key && entry.value.isNotEmpty) {
          await Achievements.unlock(
            achievement: Achievement(androidID: entry.value, iOSID: ''),
          );
        }
      }
    } catch (_) {
      /* Offline and auth failures never affect local progress. */
    }
  }

  @override
  Future<void> syncMechanics(int broken, int rotated, int combos) async {
    if (!PlayGamesConfig.available) return;
    try {
      if (!await GameAuth.isSignedIn) return;
      final counts = <String, int>{
        'break': broken,
        'rotate': rotated,
        'combo': combos,
      };
      const thresholds = <String, int>{'break': 1, 'rotate': 3, 'combo': 2};
      for (final key in counts.keys) {
        final id = PlayGamesConfig.mechanicAchievementIds[key] ?? '';
        if (id.isNotEmpty && counts[key]! >= thresholds[key]!) {
          await Achievements.unlock(
            achievement: Achievement(androidID: id, iOSID: ''),
          );
        }
      }
    } catch (_) {
      /* Offline does not affect local progress. */
    }
  }

  @override
  Future<bool> showAchievements() async {
    if (!PlayGamesConfig.available) return false;
    try {
      if (!await GameAuth.isSignedIn) return false;
      await Achievements.showAchievements();
      return true;
    } catch (_) {
      return false;
    }
  }
}
