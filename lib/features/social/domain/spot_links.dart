/// Liens publics vers un spot, utilisés pour le partage et les deep links.
///
/// Le lien pointe vers Firebase Hosting (`https://<projet>.web.app`) :
/// - si l'app est installée, Android l'ouvre directement (App Link vérifié
///   par `.well-known/assetlinks.json`) sur la route `/spot/<id>` ;
/// - sinon, le navigateur affiche une petite page avec un bouton
///   `spotshare://app/spot/<id>` (schéma personnalisé, aussi sur iOS).
///
/// Dans les deux cas, go_router ne garde que le chemin (`/spot/<id>`) :
/// c'est exactement la route de la fiche, aucun code de parsing à écrire.
abstract final class SpotLinks {
  static const host = 'spotshare-a403d.web.app';
  static const appScheme = 'spotshare';

  /// Lien https partageable, ex. `https://spotshare-a403d.web.app/spot/abc`.
  static Uri web(String spotId) => Uri.https(host, '/spot/$spotId');

  /// Lien qui ouvre directement l'app, ex. `spotshare://app/spot/abc`.
  static Uri app(String spotId) =>
      Uri(scheme: appScheme, host: 'app', path: '/spot/$spotId');
}
