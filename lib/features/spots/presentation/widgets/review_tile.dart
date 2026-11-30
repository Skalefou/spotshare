import 'package:material_ui/material_ui.dart';

import '../../../profile/presentation/widgets/user_avatar.dart';
import '../../domain/review.dart';
import 'rating_stars.dart';

/// Un avis : auteur, note, date et commentaire.
class ReviewTile extends StatelessWidget {
  const ReviewTile({required this.review, super.key});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Date localisée (FR/EN) fournie par Material, sans configuration intl.
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(review.createdAt);
    return ListTile(
      leading: UserAvatar(
        name: review.authorName,
        imageUrl: review.authorAvatarUrl,
        radius: 20,
      ),
      title: Row(
        children: [
          Expanded(child: Text(review.authorName)),
          Text(date, style: theme.textTheme.bodySmall),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 4),
          RatingStars(rating: review.rating.toDouble(), size: 16),
          if (review.comment.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(review.comment),
          ],
        ],
      ),
    );
  }
}
