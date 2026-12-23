import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/core/localization/generated/app_localizations.dart';

void main() {
  test('generated localization supports 30 locales', () {
    expect(AppLocalizations.supportedLocales.length, 30);
  });
}
