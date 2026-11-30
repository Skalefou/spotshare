import '../review.dart';
import '../spot_repository.dart';

/// Avis de la communauté sur un spot. Les avis sans commentaire
/// (note seule) sont placés après ceux qui en ont un : plus utiles à lire.
class WatchSpotReviews {
  const WatchSpotReviews(this._spots);

  final SpotRepository _spots;

  Stream<List<Review>> call(String spotId) =>
      _spots.watchReviews(spotId).map(_withCommentsFirst);

  static List<Review> _withCommentsFirst(List<Review> reviews) => [
        ...reviews.where((r) => r.comment.trim().isNotEmpty),
        ...reviews.where((r) => r.comment.trim().isEmpty),
      ];
}
