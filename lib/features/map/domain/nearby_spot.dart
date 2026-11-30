import '../../spots/domain/geo_position.dart';
import '../../spots/domain/spot.dart';

/// Un spot accompagné de sa distance à l'utilisateur.
typedef NearbySpot = ({Spot spot, double? distanceMeters});

/// Filtre géolocalisé : garde les spots dans un rayon autour de
/// [origin] et les trie du plus proche au plus loin.
///
/// Fonction pure du domaine, testée sans GPS ni Firebase.
/// - [origin] `null` (position inconnue) : tous les spots, sans distance.
/// - [radiusMeters] `null` : pas de limite de distance.
List<NearbySpot> filterNearbySpots(
  List<Spot> spots, {
  GeoPosition? origin,
  double? radiusMeters,
}) {
  if (origin == null) {
    return [for (final spot in spots) (spot: spot, distanceMeters: null)];
  }
  final withDistance =
      [
            for (final spot in spots)
              (spot: spot, distanceMeters: origin.distanceTo(spot.position)),
          ]
          .where(
            (s) => radiusMeters == null || s.distanceMeters <= radiusMeters,
          )
          .toList()
        ..sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
  return [
    for (final s in withDistance)
      (spot: s.spot, distanceMeters: s.distanceMeters),
  ];
}
