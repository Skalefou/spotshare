/// État de la connexion de l'appareil.
///
/// Interface en Dart pur : les use cases en dépendent sans connaître le
/// package utilisé.
abstract interface class ConnectivityService {
  /// `true` si l'appareil a une connexion (Wi-Fi, mobile…).
  ///
  /// Ça ne garantit pas que le serveur répond (Wi-Fi sans Internet) : les
  /// appels réseau doivent toujours gérer leurs erreurs.
  Future<bool> isOnline();

  /// Émet l'état actuel, puis chaque changement (sans doublon).
  Stream<bool> watchIsOnline();
}
