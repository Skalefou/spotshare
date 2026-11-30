import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

export '../../l10n/generated/app_localizations.dart';

/// Raccourci : `context.l10n.appTitle` au lieu de
/// `AppLocalizations.of(context).appTitle`.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
