import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';

/// Séparateur « ─── ou ─── » entre connexion e-mail et Google.
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(context.l10n.orSeparator),
          ),
          const Expanded(child: Divider()),
        ],
      ),
    );
  }
}
