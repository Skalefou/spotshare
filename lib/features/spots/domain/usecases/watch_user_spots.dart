import '../spot.dart';
import '../spot_repository.dart';

/// Suit les spots créés par un utilisateur (tableau de bord du profil).
class WatchUserSpots {
  const WatchUserSpots(this._spots);

  final SpotRepository _spots;

  Stream<List<Spot>> call(String uid) => _spots.watchSpotsByAuthor(uid);
}
