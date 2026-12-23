import 'package:flutter/foundation.dart';

abstract final class GameConfig {
  static const int levelCount = 1500;

  /// Compile-time only. NEVER persist or expose in release builds.
  static const bool _adminRequested = bool.fromEnvironment('OKIVA_ADMIN');
  static bool get adminEnabled => kDebugMode && _adminRequested;
}
