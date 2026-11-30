import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

export '../../l10n/generated/app_localizations.dart';

/// Délégués de traduction de l'app (nos textes + ceux des widgets système).
///
/// On n'utilise pas `AppLocalizations.localizationsDelegates` : le code
/// généré pointe vers les traductions de l'ancien `flutter/material`, alors
/// que l'app utilise le package `material_ui` (ses propres textes :
/// « Annuler », « Coller », sélecteur de date…).
const List<LocalizationsDelegate<Object>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate, // material_ui
  GlobalCupertinoLocalizations.delegate, // cupertino_ui
  GlobalWidgetsLocalizations.delegate,
];

/// Raccourci : `context.l10n.appTitle` au lieu de
/// `AppLocalizations.of(context).appTitle`.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
