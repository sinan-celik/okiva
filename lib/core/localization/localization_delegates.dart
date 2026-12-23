import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

const List<LocalizationsDelegate<dynamic>> okivaLocalizationsDelegates =
    <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ];
