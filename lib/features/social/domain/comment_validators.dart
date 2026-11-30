enum CommentError { empty, tooLong }

/// Règles de saisie d'un commentaire (miroir des règles Firestore).
abstract final class CommentValidators {
  static const int maxLength = 500;

  static CommentError? text(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return CommentError.empty;
    if (trimmed.length > maxLength) return CommentError.tooLong;
    return null;
  }
}
