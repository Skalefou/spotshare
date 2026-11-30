import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../spots/domain/spot.dart';
import '../../../spots/presentation/spot_category_ui.dart';
import 'feed_overlay_style.dart';

/// Texte en bas à gauche d'une carte du feed.
class FeedSpotInfo extends StatelessWidget {
  const FeedSpotInfo({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Chip(
          avatar: Icon(spot.category.icon, size: 18),
          label: Text(spot.category.label(l10n)),
          visualDensity: VisualDensity.compact,
        ),
        const SizedBox(height: 8),
        Text(
          spot.title,
          style: FeedOverlayStyle.apply(textTheme.headlineSmall),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          spot.address,
          style: FeedOverlayStyle.apply(textTheme.bodyMedium),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          l10n.spotSharedBy(spot.authorName),
          style: FeedOverlayStyle.apply(textTheme.bodySmall),
        ),
      ],
    );
  }
}
