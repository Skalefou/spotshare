import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';

/// Demande confirmation : un spot non publié n'existe nulle part ailleurs.
/// Retourne `true` si l'utilisateur confirme la suppression.
Future<bool> showDiscardPendingSpotDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(context.l10n.discardPendingSpotTitle),
      content: Text(context.l10n.discardPendingSpotMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(context.l10n.pendingSpotDiscard),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
