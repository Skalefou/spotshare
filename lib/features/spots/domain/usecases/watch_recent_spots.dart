import '../spot.dart';
import '../spot_repository.dart';

class WatchRecentSpots {
  const WatchRecentSpots(this._spots);

  final SpotRepository _spots;

  Stream<List<Spot>> call() => _spots.watchRecentSpots();
}
