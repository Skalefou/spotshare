import 'package:material_ui/material_ui.dart';

import '../../../spots/domain/spot_category.dart';
import '../../../spots/presentation/spot_category_ui.dart';

/// Épingle d'un spot sur la carte, avec l'icône de sa catégorie.
class SpotMarker extends StatelessWidget {
  const SpotMarker({
    required this.category,
    this.selected = false,
    super.key,
  });

  final SpotCategory category;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final background = selected ? colors.tertiary : colors.primary;
    final foreground = selected ? colors.onTertiary : colors.onPrimary;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: Border.all(color: colors.surface, width: 2),
        boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black26)],
      ),
      child: Center(child: Icon(category.icon, size: 18, color: foreground)),
    );
  }
}

/// Bulle regroupant plusieurs spots proches (clustering).
class ClusterBubble extends StatelessWidget {
  const ClusterBubble({required this.count, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        shape: BoxShape.circle,
        border: Border.all(color: colors.secondary, width: 2),
      ),
      child: Center(
        child: Text(
          '$count',
          style: TextStyle(
            color: colors.onSecondaryContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// Point bleu de la position de l'utilisateur.
class UserLocationDot extends StatelessWidget {
  const UserLocationDot({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.blue,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: const [BoxShadow(blurRadius: 6, color: Colors.black38)],
      ),
    );
  }
}
