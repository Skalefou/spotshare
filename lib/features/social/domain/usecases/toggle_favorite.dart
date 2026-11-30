import '../social_repositories.dart';

/// Ajoute ou retire un spot des favoris selon son état actuel.
class ToggleFavorite {
  const ToggleFavorite(this._favorites);

  final FavoriteRepository _favorites;

  Future<void> call({
    required String uid,
    required String spotId,
    required bool isFavorite,
  }) =>
      isFavorite
          ? _favorites.removeFavorite(uid, spotId)
          : _favorites.addFavorite(uid, spotId);
}
