/// Chemins des routes, centralisés pour éviter les chaînes en double.
abstract final class AppRoutes {
  static const splash = '/splash';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const feed = '/feed';
  static const map = '/map';
  static const create = '/create';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const settings = '/settings';

  /// Fiche d'un spot. Sert aussi de cible aux deep links (axe 5).
  static String spot(String spotId) => '/spot/$spotId';

  /// Édition d'un spot (réservée à son auteur).
  static String editSpot(String spotId) => '/spot/$spotId/edit';

  /// Galerie plein écran, ouverte sur la photo [index].
  static String spotPhotos(String spotId, {int index = 0}) =>
      '/spot/$spotId/photos?index=$index';
}
