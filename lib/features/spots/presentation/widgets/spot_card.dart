import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../domain/spot.dart';
import '../spot_category_ui.dart';
import '../spot_hero_tags.dart';
import 'spot_image.dart';
import 'spot_rating_summary.dart';

/// Carte d'un spot dans une liste. Le tap ouvre la fiche ; la photo
/// « vole » jusqu'à la galerie grâce au même tag Hero.
class SpotCard extends StatelessWidget {
  const SpotCard({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        onTap: () => context.push(AppRoutes.spot(spot.id)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: SpotHeroTags.photo(spot.id, 0),
                child: SpotImage(url: spot.coverUrl),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    spot.title,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(spot.category.icon, size: 16),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          spot.category.label(context.l10n),
                          style: textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Réduit la note plutôt que de déborder (carte étroite,
                  // grande taille de texte).
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SpotRatingSummary(spot: spot),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
