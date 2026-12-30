import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';

/// Demande confirmation : ce qui n'est pas publié n'existe nulle part
/// ailleurs. Retourne `true` si l'utilisateur confirme.
Future<bool> showDiscardPendingSpotDialog(
  BuildContext context, {
  required bool isEdit,
}) async {
  final l10n = context.l10n;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        isEdit ? l10n.discardPendingEditTitle : l10n.discardPendingSpotTitle,
      ),
      content: Text(
        isEdit
            ? l10n.discardPendingEditMessage
            : l10n.discardPendingSpotMessage,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(
            isEdit ? l10n.pendingEditDiscard : l10n.pendingSpotDiscard,
          ),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
