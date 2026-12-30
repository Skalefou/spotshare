import 'package:flutter/foundation.dart' show listEquals;

import '../../../core/data/firestore_failure_mapper.dart';
import '../../../core/offline/offline_first.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/spot_repository.dart';
import 'local/spot_local_data_source.dart';
import 'spot_remote_data_source.dart';

/// Implémentation « offline-first » de [SpotRepository].
///
/// - Spots : affichés depuis la base locale (Drift), que Firestore met à
///   jour en arrière-plan (voir [offlineFirst]).
/// - Avis : lus directement dans Firestore, dont le cache intégré suffit
///   pour relire hors-ligne les avis déjà consultés.
class SpotRepositoryImpl implements SpotRepository {
  SpotRepositoryImpl(this._remote, this._local);

  final SpotRemoteDataSource _remote;
  final SpotLocalDataSource _local;

  @override
  Stream<List<Spot>> watchRecentSpots({int limit = 50}) =>
      offlineFirst<List<Spot>>(
        local: _local.watchRecent(limit),
        remote: _remote.watchRecent(limit),
        // Le cache Firestore peut être incomplet : il complète la base
        // locale, mais seul le serveur peut y supprimer des spots.
        save: (snapshot) => snapshot.isFromCache
            ? _local.save(snapshot.value)
            : _local.replaceRecent(snapshot.value, limit: limit),
        isEmpty: (spots) => spots.isEmpty,
      ).distinct(listEquals).handleError(_rethrowAsFailure);

  @override
  Stream<Spot?> watchSpot(String spotId) => offlineFirst<Spot?>(
    local: _local.watch(spotId),
    remote: _remote.watch(spotId),
    save: (snapshot) => switch (snapshot) {
      (value: final Spot spot, isFromCache: _) => _local.save([spot]),
      // Le serveur confirme que le spot n'existe plus.
      (value: null, isFromCache: false) => _local.delete(spotId),
      // Absent du cache Firestore : on ne peut rien en conclure.
      (value: null, isFromCache: true) => Future<void>.value(),
    },
    isEmpty: (spot) => spot == null,
  ).distinct().handleError(_rethrowAsFailure);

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
