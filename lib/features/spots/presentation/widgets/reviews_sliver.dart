import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/error_view.dart';
import '../spot_providers.dart';
import 'rate_spot_sheet.dart';
import 'review_tile.dart';

/// Section « Avis de la communauté » sous forme de sliver.
///
/// Un `SliverList` ne construit que les avis visibles à l'écran : la fiche
/// reste fluide même avec beaucoup d'avis. Ce widget écoute son propre
/// provider, donc un nouvel avis ne reconstruit que cette section.
class ReviewsSliver extends ConsumerWidget {
  const ReviewsSliver({required this.spotId, super.key});

  final String spotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviews = ref.watch(spotReviewsProvider(spotId));
    final l10n = context.l10n;
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.reviewsTitle,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => showRateSpotSheet(context, spotId),
                  icon: const Icon(Icons.star_outline_rounded),
                  label: Text(l10n.rateAction),
                ),
              ],
            ),
          ),
        ),
        switch (reviews) {
          AsyncData(value: final list) when list.isEmpty => SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(l10n.reviewsEmpty),
              ),
            ),
          AsyncData(value: final list) => SliverList.builder(
              itemCount: list.length,
              itemBuilder: (context, index) => ReviewTile(review: list[index]),
            ),
          AsyncError(:final error) => SliverToBoxAdapter(
              child: ErrorView(
                error: error,
                onRetry: () => ref.invalidate(spotReviewsProvider(spotId)),
              ),
            ),
          AsyncLoading() => const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
        },
        const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
      ],
    );
  }
}
