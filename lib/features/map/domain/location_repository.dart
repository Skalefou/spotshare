import '../../spots/domain/geo_position.dart';

/// Accès à la position de l'appareil.
abstract interface class LocationRepository {
  /// Position actuelle. Demande la permission si nécessaire.
  /// Lève un `LocationFailure` si le GPS est coupé ou la permission refusée.
  Future<GeoPosition> currentPosition();

  /// Ouvre les réglages adaptés (GPS désactivé, ou permission refusée
  /// définitivement : seul l'utilisateur peut la réactiver).
  Future<void> openSettings({required bool locationServices});
}
