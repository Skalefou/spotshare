import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../domain/spot.dart';
import 'rating_stars.dart';

/// « ★★★★☆ 4.2 · 12 avis », ou « Pas encore noté ».
class SpotRatingSummary extends StatelessWidget {
  const SpotRatingSummary({required this.spot, super.key});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    if (spot.ratingCount == 0) {
      return Text(l10n.noRatingYet, style: textTheme.bodyMedium);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RatingStars(rating: spot.averageRating),
        const SizedBox(width: 6),
        Text(
          spot.averageRating.toStringAsFixed(1),
          style: textTheme.titleSmall,
        ),
        const SizedBox(width: 6),
        Text(l10n.ratingCount(spot.ratingCount), style: textTheme.bodyMedium),
      ],
    );
  }
}
