import '../spot.dart';
import '../spot_repository.dart';

/// Suit un spot en temps réel (note moyenne, photos…).
class WatchSpotDetails {
  const WatchSpotDetails(this._spots);

  final SpotRepository _spots;

  Stream<Spot?> call(String spotId) => _spots.watchSpot(spotId);
}
