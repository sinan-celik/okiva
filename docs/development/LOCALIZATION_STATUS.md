# Localization status v0.41.2

- The app exposes 30 locales through Flutter `gen_l10n`; each ARB file has 84
  matching message keys.
- `python tool/check_locales.py` checks key and `{level}` placeholder parity.
- `python tool/check_translation_quality.py` checks 25 non-beta locales for the
  28 strings added in the v0.13 localization step and compares those values
  with the legacy runtime dictionary. It also checks the two Firebase consent
  messages in all 30 ARBs (runtime uses generated ARB localization).
- These automated checks do not establish translation quality. Native-speaker
  proofreading remains required for all locales, including the five locales
  marked Beta in Settings.
- Remaining QA: plurals and inflection, Arabic/Persian RTL, Urdu RTL,
  bidirectional icons/touch targets, CJK fonts, narrow-screen overflow and
  Flutter rendering on devices.
- Runtime localization is generated from `l10n/app_*.arb`; do not treat
  `lib/core/localization/strings.dart` as the source of truth.
- Runtime Material/Cupertino/Widgets delegates come from
  `material_ui`'s `GlobalMaterialLocalizations.delegates`. The generated file
  still contains an unused legacy delegate list because Flutter's current
  `gen-l10n` template has not migrated; `l10n.yaml` scopes its deprecation
  suppression to generated code.
