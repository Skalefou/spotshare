import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../spots/domain/spot.dart';
import '../../../spots/presentation/spot_hero_tags.dart';
import '../../../spots/presentation/widgets/spot_image.dart';
import 'feed_action_rail.dart';
import 'feed_spot_info.dart';

/// Une page du feed : photo plein écran, infos et actions superposées.
class FeedCard extends StatelessWidget {
  const FeedCard({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          // Raccourci tactile : le lecteur d'écran a le bouton « Détails ».
          excludeFromSemantics: true,
          onTap: () => context.push(AppRoutes.spot(spot.id)),
          child: Hero(
            tag: SpotHeroTags.photo(spot.id, 0),
            child: SpotImage(url: spot.coverUrl),
          ),
        ),
        // Dégradé sombre en haut (titre de l'app, barre de statut) et en bas
        // (infos, actions) : le texte blanc reste lisible sur une photo claire.
        const IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.2, 0.5, 1],
                colors: [
                  Colors.black87,
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black87,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 88,
          bottom: 24,
          child: FeedSpotInfo(spot: spot),
        ),
        Positioned(right: 8, bottom: 24, child: FeedActionRail(spot: spot)),
      ],
    );
  }
}
