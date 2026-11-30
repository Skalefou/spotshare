import 'comment.dart';

/// Favoris (« likes ») d'un utilisateur.
abstract interface class FavoriteRepository {
  /// Ids des spots favoris de [uid], mis à jour en temps réel.
  Stream<Set<String>> watchFavoriteSpotIds(String uid);

  Future<void> addFavorite(String uid, String spotId);

  Future<void> removeFavorite(String uid, String spotId);
}

/// Fil de commentaires d'un spot.
abstract interface class CommentRepository {
  /// Commentaires du plus ancien au plus récent (ordre de lecture).
  Stream<List<Comment>> watchComments(String spotId);

  /// L'id et la date du commentaire sont attribués par la base.
  Future<void> addComment(String spotId, Comment comment);

  Future<void> deleteComment(String spotId, String commentId);
}
