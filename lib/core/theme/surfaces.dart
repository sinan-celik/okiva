import 'package:material_ui/material_ui.dart';

abstract final class Surfaces {
  static bool dark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;
  static Color panel(BuildContext context) =>
      dark(context) ? const Color(0xFF252B45) : Colors.white;
  static Color ink(BuildContext context) =>
      dark(context) ? const Color(0xFFF0F2FF) : const Color(0xFF202A52);
  static Color muted(BuildContext context) =>
      dark(context) ? const Color(0xFFB5BED8) : const Color(0xFF7480A2);
  static Color accentPanel(BuildContext context) =>
      dark(context) ? const Color(0xFF343158) : const Color(0xFFEDE7FF);
}
