import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class TelemetryBackend {
  Future<void> initialize();
  Future<void> setCollectionEnabled(bool enabled);
  Future<void> logEvent(String name, Map<String, Object> parameters);
  Future<void> logPurchase({
    required String productId,
    required String cardType,
    required int quantity,
    double? value,
    String? currency,
  });
  Future<void> setUserProperty(String name, String? value);
  Future<void> recordError(Object error, StackTrace stackTrace);
}

class AppTelemetry {
  AppTelemetry._(this._backend, {required bool enabled}) : _enabled = enabled;

  @visibleForTesting
  AppTelemetry.forTesting({
    required TelemetryBackend backend,
    required bool enabled,
  }) : this._(backend, enabled: enabled);

  static const bool _firebaseEnabled =
      bool.fromEnvironment('OKIVA_FIREBASE_ENABLED');
  static final AppTelemetry instance = AppTelemetry._(
    FirebaseTelemetryBackend(),
    enabled: _firebaseEnabled,
  );

  static const consentPreferenceKey = 'firebase_telemetry_consent_v1';

  final TelemetryBackend _backend;
  final bool _enabled;
  bool _initializing = false;
  bool _initialized = false;
  bool _consentGranted = false;
  bool _collectionActive = false;
  String? _appLanguage;
  String? _country;

  bool get consentGranted => _consentGranted;

  Future<void> initialize() async {
    if (!_enabled || _initialized || _initializing) return;
    _initializing = true;
    try {
      await _backend.initialize();
      final preferences = await SharedPreferences.getInstance();
      _consentGranted = preferences.getBool(consentPreferenceKey) ?? false;
      _initialized = true;
      await _applyCollectionConsent();
    } finally {
      _initializing = false;
    }
  }

  Future<bool> loadConsent() async {
    final preferences = await SharedPreferences.getInstance();
    _consentGranted =
        preferences.getBool(consentPreferenceKey) ?? _consentGranted;
    return _consentGranted;
  }

  Future<void> setConsent(bool granted) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(consentPreferenceKey, granted);
    _consentGranted = granted;
    await _applyCollectionConsent();
  }

  Future<void> _applyCollectionConsent() async {
    if (!_enabled || !_initialized) return;
    try {
      await _backend.setCollectionEnabled(_consentGranted);
      _collectionActive = _consentGranted;
      if (_collectionActive) await _syncUserProperties();
    } catch (error, stackTrace) {
      _collectionActive = false;
      debugPrint('Firebase consent update failed: $error\n$stackTrace');
    }
  }

  Future<void> updateUserContext({
    required String appLanguage,
    String? country,
  }) async {
    if (_appLanguage == appLanguage && _country == country) return;
    _appLanguage = appLanguage;
    _country = country?.toUpperCase();
    if (_collectionActive) await _syncUserProperties();
  }

  Future<void> _syncUserProperties() async {
    await _run('user properties', () async {
      await _backend.setUserProperty('app_language', _appLanguage);
      await _backend.setUserProperty('country', _country);
    });
  }

  Future<void> logAppStart() =>
      _logEvent('app_start', const <String, Object>{});

  Future<void> logGameStart() =>
      _logEvent('game_start', const <String, Object>{});

  Future<void> logLevelStart(int levelId) => _logEvent(
        'level_start',
        <String, Object>{'level_id': levelId},
      );

  Future<void> logRewardedAdImpression() => _logEvent(
        'ad_impression',
        const <String, Object>{
          'ad_format': 'rewarded',
          'ad_platform': 'admob',
        },
      );

  Future<void> logRewardedAdEarned({
    required String rewardType,
    required int rewardAmount,
  }) =>
      _logEvent(
        'rewarded_ad_earned',
        <String, Object>{
          'reward_type': rewardType,
          'reward_amount': rewardAmount,
        },
      );

  Future<void> logPurchase({
    required String productId,
    required String cardType,
    required int quantity,
    double? value,
    String? currency,
  }) async {
    if (!_canCollect) return;
    final includePrice =
        value != null && value.isFinite && value >= 0 && currency != null;
    await _run(
        'purchase event',
        () => _backend.logPurchase(
              productId: productId,
              cardType: cardType,
              quantity: quantity,
              value: includePrice ? value : null,
              currency: includePrice ? currency : null,
            ));
  }

  Future<void> recordNonFatal(Object error, StackTrace stackTrace) async {
    if (!_canCollect) return;
    await _run('non-fatal error report',
        () => _backend.recordError(error, stackTrace));
  }

  Future<void> _logEvent(String name, Map<String, Object> parameters) async {
    if (!_canCollect) return;
    await _run(name, () => _backend.logEvent(name, parameters));
  }

  bool get _canCollect => _enabled && _initialized && _collectionActive;

  Future<void> _run(String operation, Future<void> Function() action) async {
    try {
      await action();
    } catch (error, stackTrace) {
      debugPrint('Firebase $operation failed: $error\n$stackTrace');
    }
  }
}

class FirebaseTelemetryBackend implements TelemetryBackend {
  static const _firebaseOptions = FirebaseOptions(
    apiKey: String.fromEnvironment('FIREBASE_API_KEY'),
    appId: String.fromEnvironment('FIREBASE_APP_ID'),
    messagingSenderId: String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID'),
    projectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
  );

  FirebaseAnalytics? _analytics;
  FirebaseCrashlytics? _crashlytics;
  FlutterExceptionHandler? _previousFlutterErrorHandler;
  bool Function(Object, StackTrace)? _previousPlatformErrorHandler;
  bool _handlersInstalled = false;

  @override
  Future<void> initialize() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      throw UnsupportedError(
          'Firebase telemetry is currently configured for Android only.');
    }
    if (_firebaseOptions.apiKey.isEmpty ||
        _firebaseOptions.appId.isEmpty ||
        _firebaseOptions.messagingSenderId.isEmpty ||
        _firebaseOptions.projectId.isEmpty) {
      throw StateError(
          'Firebase is enabled but its local app options are incomplete.');
    }
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: _firebaseOptions);
    }
    _analytics = FirebaseAnalytics.instance;
    _crashlytics = FirebaseCrashlytics.instance;
    await _analytics!.setAnalyticsCollectionEnabled(false);
    await _crashlytics!.setCrashlyticsCollectionEnabled(false);
  }

  @override
  Future<void> setCollectionEnabled(bool enabled) async {
    final analytics = _analytics;
    final crashlytics = _crashlytics;
    if (analytics == null || crashlytics == null) {
      throw StateError('Firebase telemetry has not been initialized.');
    }
    if (!enabled) {
      try {
        await analytics.setAnalyticsCollectionEnabled(false);
      } finally {
        await crashlytics.setCrashlyticsCollectionEnabled(false);
        _restoreErrorHandlers();
        await crashlytics.deleteUnsentReports();
      }
      return;
    }

    await crashlytics.setCrashlyticsCollectionEnabled(true);
    try {
      await analytics.setAnalyticsCollectionEnabled(true);
      _installErrorHandlers(crashlytics);
    } catch (_) {
      await crashlytics.setCrashlyticsCollectionEnabled(false);
      rethrow;
    }
  }

  void _installErrorHandlers(FirebaseCrashlytics crashlytics) {
    if (_handlersInstalled) return;
    _previousFlutterErrorHandler = FlutterError.onError;
    _previousPlatformErrorHandler = PlatformDispatcher.instance.onError;
    FlutterError.onError = (details) {
      unawaited(crashlytics.recordFlutterFatalError(details));
      _previousFlutterErrorHandler?.call(details);
    };
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      unawaited(crashlytics.recordError(error, stackTrace, fatal: true));
      return _previousPlatformErrorHandler?.call(error, stackTrace) ?? true;
    };
    _handlersInstalled = true;
  }

  void _restoreErrorHandlers() {
    if (!_handlersInstalled) return;
    FlutterError.onError = _previousFlutterErrorHandler;
    PlatformDispatcher.instance.onError = _previousPlatformErrorHandler;
    _previousFlutterErrorHandler = null;
    _previousPlatformErrorHandler = null;
    _handlersInstalled = false;
  }

  @override
  Future<void> logEvent(String name, Map<String, Object> parameters) =>
      _requireAnalytics().logEvent(name: name, parameters: parameters);

  @override
  Future<void> logPurchase({
    required String productId,
    required String cardType,
    required int quantity,
    double? value,
    String? currency,
  }) =>
      _requireAnalytics().logPurchase(
        value: value,
        currency: currency,
        items: [
          AnalyticsEventItem(
            itemId: productId,
            itemCategory: 'helper_card',
            itemName: cardType,
            quantity: quantity,
          ),
        ],
        parameters: const {'provider': 'revenuecat'},
      );

  @override
  Future<void> setUserProperty(String name, String? value) async {
    await _requireAnalytics().setUserProperty(name: name, value: value);
    if (value != null) {
      await _requireCrashlytics().setCustomKey(name, value);
    }
  }

  @override
  Future<void> recordError(Object error, StackTrace stackTrace) =>
      _requireCrashlytics().recordError(error, stackTrace, fatal: false);

  FirebaseAnalytics _requireAnalytics() =>
      _analytics ??
      (throw StateError('Firebase Analytics is not initialized.'));

  FirebaseCrashlytics _requireCrashlytics() =>
      _crashlytics ?? (throw StateError('Crashlytics is not initialized.'));
}
