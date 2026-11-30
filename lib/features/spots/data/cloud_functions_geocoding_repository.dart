import 'package:cloud_functions/cloud_functions.dart';

import '../../../core/error/failure.dart';
import '../domain/geo_position.dart';
import '../domain/geocoding_repository.dart';

/// Géocodage via les Cloud Functions `geocodeSearch` / `geocodeReverse`.
///
/// L'application n'appelle jamais le service de géocodage directement :
/// la fonction ajoute la clé d'API (stockée dans Secret Manager) côté
/// serveur et vérifie que l'utilisateur est connecté.
class CloudFunctionsGeocodingRepository implements GeocodingRepository {
  CloudFunctionsGeocodingRepository(this._functions);

  final FirebaseFunctions _functions;

  @override
  Future<List<Place>> search(String query) async {
    final data = await _call('geocodeSearch', {'query': query});
    final results = data['results'] as List<dynamic>? ?? const [];
    return [
      for (final item in results.cast<Map<Object?, Object?>>())
        (
          label: item['label']! as String,
          position: GeoPosition(
            latitude: (item['lat']! as num).toDouble(),
            longitude: (item['lng']! as num).toDouble(),
          ),
        ),
    ];
  }

  @override
  Future<String?> reverse(GeoPosition position) async {
    final data = await _call('geocodeReverse', {
      'lat': position.latitude,
      'lng': position.longitude,
    });
    return data['label'] as String?;
  }

  Future<Map<Object?, Object?>> _call(
    String name,
    Map<String, Object?> payload,
  ) async {
    try {
      final result = await _functions.httpsCallable(name).call<Object?>(payload);
      return result.data as Map<Object?, Object?>? ?? const {};
    } on FirebaseFunctionsException catch (error) {
      throw switch (error.code) {
        'unauthenticated' || 'permission-denied' =>
          PermissionFailure(error.message),
        'unavailable' || 'deadline-exceeded' => NetworkFailure(error.message),
        _ => UnknownFailure('${error.code}: ${error.message}'),
      };
    }
  }
}
