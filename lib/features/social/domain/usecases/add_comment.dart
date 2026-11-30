import '../comment.dart';
import '../comment_validators.dart';
import '../social_repositories.dart';

/// Publie un commentaire après validation du texte.
class AddComment {
  const AddComment(this._comments);

  final CommentRepository _comments;

  Future<void> call(String spotId, Comment comment) {
    final error = CommentValidators.text(comment.text);
    if (error != null) {
      throw ArgumentError.value(comment.text, 'text', error.name);
    }
    return _comments.addComment(
      spotId,
      comment.copyWith(text: comment.text.trim()),
    );
  }
}
