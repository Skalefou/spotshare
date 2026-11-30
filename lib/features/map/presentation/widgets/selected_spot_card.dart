import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../spots/presentation/spot_category_ui.dart';
import '../../../spots/presentation/spot_hero_tags.dart';
import '../../../spots/presentation/widgets/spot_image.dart';
import '../../../spots/presentation/widgets/spot_rating_summary.dart';
import '../../domain/nearby_spot.dart';
import '../distance_format.dart';

/// Aperçu du spot touché sur la carte. Un tap ouvre la fiche (Hero).
class SelectedSpotCard extends StatelessWidget {
  const SelectedSpotCard({required this.nearby, super.key});

  final NearbySpot nearby;

  @override
  Widget build(BuildContext context) {
    final spot = nearby.spot;
    final distance = nearby.distanceMeters;
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        onTap: () => context.push(AppRoutes.spot(spot.id)),
        child: SizedBox(
          height: 112,
          child: Row(
            children: [
              SizedBox(
                width: 112,
                child: Hero(
                  tag: SpotHeroTags.photo(spot.id, 0),
                  child: SpotImage(url: spot.coverUrl),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        spot.title,
                        style: textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        [
                          spot.category.label(l10n),
                          if (distance != null) formatDistance(distance, l10n),
                        ].join(' · '),
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 4),
                      SpotRatingSummary(spot: spot),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
