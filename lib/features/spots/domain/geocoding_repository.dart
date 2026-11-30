import 'geo_position.dart';

/// Lieu trouvé par une recherche d'adresse.
typedef Place = ({String label, GeoPosition position});

/// Conversion adresse ↔ coordonnées.
///
/// L'implémentation appelle une Cloud Function : la clé d'API du service
/// de géocodage reste côté serveur, jamais dans l'application.
abstract interface class GeocodingRepository {
  Future<List<Place>> search(String query);

  /// Adresse lisible d'une position (`null` si introuvable).
  Future<String?> reverse(GeoPosition position);
}
