import '../../../core/data/firestore_failure_mapper.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/spot_repository.dart';
import 'spot_remote_data_source.dart';

/// Implémentation de [SpotRepository].
///
/// Pour l'instant, simple délégation à Firestore (qui a déjà son propre
/// cache hors-ligne). La base locale Drift (axe 6) viendra s'insérer ici,
/// sans changer l'interface vue par le domaine.
class SpotRepositoryImpl implements SpotRepository {
  SpotRepositoryImpl(this._remote);

  final SpotRemoteDataSource _remote;

  @override
  Stream<List<Spot>> watchRecentSpots({int limit = 50}) =>
      _remote
          .watchRecent(limit)
          .map((snapshot) => snapshot.value)
          .handleError(_rethrowAsFailure);

  @override
  Stream<Spot?> watchSpot(String spotId) =>
      _remote
          .watch(spotId)
          .map((snapshot) => snapshot.value)
          .handleError(_rethrowAsFailure);

  @override
  Stream<List<Review>> watchReviews(String spotId) =>
      _remote.watchReviews(spotId).handleError(_rethrowAsFailure);

  @override
  Stream<Review?> watchUserReview(String spotId, String uid) =>
      _remote.watchUserReview(spotId, uid).handleError(_rethrowAsFailure);

  @override
  String newSpotId() => _remote.newId();

  @override
  Future<void> createSpot(Spot spot) => _guard(() => _remote.create(spot));

  @override
  Future<void> updateSpot(Spot spot) => _guard(() => _remote.update(spot));

  @override
  Future<void> submitReview(String spotId, Review review) async {
    try {
      await _remote.setReview(spotId, review);
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }

  static Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }

  static Never _rethrowAsFailure(Object error) =>
      throw mapFirestoreError(error);
}
