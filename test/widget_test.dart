import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:okiva/app/okiva_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'level': 1,
      'musicEnabled': false,
      'effectsEnabled': false,
    });
  });

  testWidgets('OkivaApp displays home screen and play button', (tester) async {
    await tester.pumpWidget(const OkivaApp());
    await tester.pump();
    expect(find.text('okiva'), findsOneWidget);
    expect(find.byKey(const Key('playButton')), findsOneWidget);
    expect(find.text('Hadi oynayalım!'), findsOneWidget);
  });
}
