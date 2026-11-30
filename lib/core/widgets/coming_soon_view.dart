import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';

/// Écran provisoire pour les onglets pas encore développés.
class ComingSoonView extends StatelessWidget {
  const ComingSoonView({
    required this.title,
    required this.icon,
    this.actions,
    super.key,
  });

  final String title;
  final IconData icon;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64),
            const SizedBox(height: 12),
            Text(context.l10n.comingSoon),
          ],
        ),
      ),
    );
  }
}
