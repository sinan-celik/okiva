import 'dart:async';

import 'package:okiva/core/localization/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../core/localization/localization_delegates.dart';
import '../core/settings/app_preferences.dart';
import '../core/theme/palette.dart';
import '../features/home/presentation/home_screen.dart';
import '../services/app_telemetry.dart';

class OkivaApp extends StatefulWidget {
  const OkivaApp({super.key});
  @override
  State<OkivaApp> createState() => _OkivaAppState();
}

class _OkivaAppState extends State<OkivaApp> {
  @override
  void initState() {
    super.initState();
    AppPreferences.instance.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: AppPreferences.instance,
      builder: (context, _) {
        final locale = AppPreferences.instance.locale;
        final language = locale.scriptCode == null
            ? locale.languageCode
            : '${locale.languageCode}_${locale.scriptCode}';
        unawaited(
          AppTelemetry.instance.updateUserContext(
            appLanguage: language,
            country:
                WidgetsBinding.instance.platformDispatcher.locale.countryCode,
          ),
        );
        return MaterialApp(
          title: 'Okiva',
          debugShowCheckedModeBanner: false,
          locale: AppPreferences.instance.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: okivaLocalizationsDelegates,
          themeMode: AppPreferences.instance.themeMode,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: Palette.background,
            colorScheme: ColorScheme.fromSeed(seedColor: Palette.violet),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFF101528),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFA997FF),
              brightness: Brightness.dark,
            ),
            cardColor: const Color(0xFF252B45),
            dialogTheme: const DialogThemeData(
              backgroundColor: Color(0xFF252B45),
            ),
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}
