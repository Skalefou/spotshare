import 'package:material_ui/material_ui.dart';

import '../error/failure_message.dart';
import '../l10n/l10n.dart';

/// Affiche une erreur traduite dans une SnackBar.
void showErrorSnackBar(BuildContext context, Object error) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(failureMessage(error, context.l10n))),
    );
}

void showInfoSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
