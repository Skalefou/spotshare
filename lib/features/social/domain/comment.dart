import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment.freezed.dart';

/// Commentaire d'un fil de discussion sous un spot.
///
/// Différent d'un avis (`Review`) : un avis porte une note et il n'y en a
/// qu'un par personne ; les commentaires, eux, forment une conversation.
@freezed
abstract class Comment with _$Comment {
  const factory Comment({
    required String id,
    required String authorId,
    required String authorName,
    required String text,
    required DateTime createdAt,
    String? authorAvatarUrl,
  }) = _Comment;
}
