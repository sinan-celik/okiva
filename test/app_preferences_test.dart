import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/core/settings/app_preferences.dart';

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
}
