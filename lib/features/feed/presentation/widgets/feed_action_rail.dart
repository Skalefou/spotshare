import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../social/presentation/widgets/comments_sheet.dart';
import '../../../social/presentation/widgets/favorite_button.dart';
import '../../../social/presentation/widgets/share_spot_button.dart';
import '../../../spots/domain/spot.dart';
import '../../../spots/presentation/widgets/rate_spot_sheet.dart';
import 'feed_action_button.dart';
import 'feed_overlay_style.dart';

/// Colonne d'actions à droite d'une carte du feed : favori, note,
/// commentaires, partage, détails. Tout se fait sans quitter le feed.
class FeedActionRail extends StatelessWidget {
  const FeedActionRail({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FeedActionButton(
          icon: Transform.scale(
            scale: 1.25,
            child: FavoriteButton(
              spotId: spot.id,
              color: FeedOverlayStyle.foreground,
            ),
          ),
          label: '${spot.favoriteCount}',
          semanticsLabel: l10n.favoritesSemantics(spot.favoriteCount),
        ),
        const SizedBox(height: 12),
        FeedActionButton(
          icon: const Icon(Icons.star_rounded),
          tooltip: l10n.rateAction,
          label: spot.ratingCount == 0
              ? l10n.rateAction
              : spot.averageRating.toStringAsFixed(1),
          semanticsLabel: spot.ratingCount == 0
              ? null
              : l10n.ratingSemantics(spot.averageRating.toStringAsFixed(1)),
          onPressed: () => showRateSpotSheet(context, spot.id),
        ),
        const SizedBox(height: 12),
        FeedActionButton(
          icon: const Icon(Icons.mode_comment_outlined),
          tooltip: l10n.commentsAction,
          label: '${spot.commentCount}',
          semanticsLabel: l10n.commentsSemantics(spot.commentCount),
          onPressed: () => showCommentsSheet(context, spot.id),
        ),
        const SizedBox(height: 12),
        FeedActionButton(
          icon: Transform.scale(
            scale: 1.25,
            child: ShareSpotButton(
              spot: spot,
              color: FeedOverlayStyle.foreground,
            ),
          ),
          label: l10n.shareAction,
        ),
        const SizedBox(height: 12),
        FeedActionButton(
          icon: const Icon(Icons.info_outline),
          tooltip: l10n.openDetails,
          label: l10n.openDetails,
          onPressed: () => context.push(AppRoutes.spot(spot.id)),
        ),
      ],
    );
  }
}
