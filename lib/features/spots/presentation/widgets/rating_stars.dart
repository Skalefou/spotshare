import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';

/// Note sur 5 affichée en étoiles (pleines, demi, vides).
class RatingStars extends StatelessWidget {
  const RatingStars({required this.rating, this.size = 18, super.key});

  final double rating;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    // Lecteur d'écran : une phrase au lieu de 5 icônes.
    return Semantics(
      label: context.l10n.ratingSemantics(rating.toStringAsFixed(1)),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 1; i <= 5; i++)
              Icon(_iconFor(i), size: size, color: color),
          ],
        ),
      ),
    );
  }

  /// Étoile n°[position] : pleine, demie (à partir de x.5) ou vide.
  IconData _iconFor(int position) {
    if (rating >= position) return Icons.star_rounded;
    if (rating >= position - 0.5) return Icons.star_half_rounded;
    return Icons.star_outline_rounded;
  }
}
