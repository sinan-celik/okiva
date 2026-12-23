import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:okiva/core/localization/generated/app_localizations.dart';
import 'package:okiva/core/localization/localization_delegates.dart';
import 'package:okiva/core/settings/app_preferences.dart';
import 'package:okiva/features/settings/presentation/settings_screen.dart';
import 'package:okiva/services/app_telemetry.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('telemetry consent is off by default and can be revoked', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await AppPreferences.instance.load();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: okivaLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SettingsScreen(),
      ),
    );
    await tester.pumpAndSettle();

    final consentSwitch = find.byType(Switch).last;
    await tester.ensureVisible(consentSwitch);
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(consentSwitch).value, isFalse);
    await tester.tap(consentSwitch);
    await tester.pumpAndSettle();
    expect(
      (await SharedPreferences.getInstance()).getBool(
        AppTelemetry.consentPreferenceKey,
      ),
      isTrue,
    );

    await tester.tap(consentSwitch);
    await tester.pumpAndSettle();
    expect(
      (await SharedPreferences.getInstance()).getBool(
        AppTelemetry.consentPreferenceKey,
      ),
      isFalse,
    );
  });
}
