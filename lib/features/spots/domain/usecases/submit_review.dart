import '../review.dart';
import '../spot_repository.dart';

/// Publie (ou modifie) l'avis de l'utilisateur sur un spot.
class SubmitReview {
  const SubmitReview(this._spots);

  static const int maxCommentLength = 500;

  final SpotRepository _spots;

  Future<void> call(String spotId, Review review) {
    final comment = review.comment.trim();
    if (comment.length > maxCommentLength) {
      throw ArgumentError.value(comment.length, 'comment', 'too long');
    }
    return _spots.submitReview(spotId, review.copyWith(comment: comment));
  }
}
