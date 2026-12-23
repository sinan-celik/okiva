import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/core/settings/app_preferences.dart';
import 'package:okiva/core/localization/strings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('theme and language choices persist in SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = AppPreferences.instance;
    await prefs.load();
    await prefs.setTheme(ThemeMode.dark);
    await prefs.setLanguage('de');
    final saved = await SharedPreferences.getInstance();
    expect(saved.getString('themeMode'), 'dark');
    expect(saved.getString('language'), 'de');
    expect(prefs.locale.languageCode, 'de');
    await prefs.setTheme(ThemeMode.system);
    await prefs.setLanguage('tr');
  });

  test('all supported languages contain the same string keys', () {
    final reference = S.values['tr']!.keys.toSet();
    for (final language in [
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
    ]) {
      expect(S.values[language]!.keys.toSet(), reference);
    }
  });
}
