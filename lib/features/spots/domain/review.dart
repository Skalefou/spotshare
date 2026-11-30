import 'package:freezed_annotation/freezed_annotation.dart';

part 'review.freezed.dart';

/// Avis d'un utilisateur sur un spot (un seul avis par utilisateur et
/// par spot : l'id de l'avis est l'uid de son auteur).
@freezed
abstract class Review with _$Review {
  @Assert('rating >= 1 && rating <= 5', 'rating must be between 1 and 5')
  const factory Review({
    required String authorId,
    required String authorName,
    required int rating,
    required String comment,
    required DateTime createdAt,
    String? authorAvatarUrl,
  }) = _Review;
}
