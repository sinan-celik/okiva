import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Single application-wide source of truth for theme and language.
class AppPreferences extends ChangeNotifier {
  AppPreferences._();
  static final AppPreferences instance = AppPreferences._();
  ThemeMode themeMode = ThemeMode.system;
  Locale locale = const Locale('tr');
  bool _loaded = false;

  Future<void> load() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final theme = prefs.getString('themeMode') ?? 'system';
    themeMode = ThemeMode.values.firstWhere(
      (e) => e.name == theme,
      orElse: () => ThemeMode.system,
    );
    final language = prefs.getString('language') ?? 'tr';
    locale = (language == 'zh_Hant'
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : Locale(
            [
                  'tr',
                  'en',
                  'de',
                  'fr',
                  'es',
                  'pt',
                  'it',
                  'nl',
                  'pl',
                  'ru',
                  'ar',
                  'ja',
                  'ko',
                  'zh',
                  'hi',
                  'th',
                  'vi',
                  'id',
                  'ms',
                  'zh_Hant',
                  'bn',
                  'ur',
                  'mr',
                  'te',
                  'ta',
                  'fa',
                  'sw',
                  'uk',
                  'fil',
                  'ro',
                ].contains(language)
                ? language
                : 'tr',
          ));
    _loaded = true;
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('themeMode', mode.name);
  }

  Future<void> setLanguage(String language) async {
    if (![
      'tr',
      'en',
      'de',
      'fr',
      'es',
      'pt',
      'it',
      'nl',
      'pl',
      'ru',
      'ar',
      'ja',
      'ko',
      'zh',
      'hi',
      'th',
      'vi',
      'id',
      'ms',
      'zh_Hant',
      'bn',
      'ur',
      'mr',
      'te',
      'ta',
      'fa',
      'sw',
      'uk',
      'fil',
      'ro',
    ].contains(language))
      return;
    locale = language == 'zh_Hant'
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : Locale(language);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', language);
  }
}
