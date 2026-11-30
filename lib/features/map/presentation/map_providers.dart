import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../spots/domain/geo_position.dart';
import '../../spots/presentation/spot_providers.dart';
import '../data/geolocator_location_repository.dart';
import '../domain/location_repository.dart';
import '../domain/nearby_spot.dart';

part 'map_providers.g.dart';

@Riverpod(keepAlive: true)
LocationRepository locationRepository(Ref ref) =>
    const GeolocatorLocationRepository();

/// Pas de nouvelle tentative automatique : Riverpod 3 relance par défaut
/// un provider en erreur, ce qui redemanderait la permission en boucle.
Duration? _noRetry(int retryCount, Object error) => null;

/// Position de l'utilisateur. `ref.invalidate` relance la demande
/// (bouton « Réessayer » ou « Ma position »).
@Riverpod(retry: _noRetry)
Future<GeoPosition> currentPosition(Ref ref) =>
    ref.watch(locationRepositoryProvider).currentPosition();

/// Rayons proposés par le filtre (en km). `null` = tous les spots.
const List<double?> mapRadiusOptions = [1, 5, 10, null];

/// Rayon de recherche choisi par l'utilisateur.
@riverpod
class MapRadius extends _$MapRadius {
  @override
  double? build() => 5;

  void select(double? radiusKm) => state = radiusKm;
}

/// Spots affichés sur la carte : filtrés par distance si la position est
/// connue, sinon tous les spots (la carte reste utilisable sans GPS).
///
/// Remarque : Firestore ne sait pas faire de requête « dans un rayon ».
/// On filtre donc côté client les spots récents ; à grande échelle, on
/// indexerait les spots par geohash pour filtrer côté serveur.
@riverpod
Future<List<NearbySpot>> nearbySpots(Ref ref) async {
  final spots = await ref.watch(recentSpotsProvider.future);
  final origin = ref.watch(currentPositionProvider).value;
  final radiusKm = ref.watch(mapRadiusProvider);
  return filterNearbySpots(
    spots,
    origin: origin,
    radiusMeters: radiusKm == null ? null : radiusKm * 1000,
  );
}
