import 'dart:async';

import 'package:flutter/foundation.dart' show listEquals;

import '../../../core/data/firestore_failure_mapper.dart';
import '../../../core/data/firestore_write.dart';
import '../../../core/offline/offline_first.dart';
import '../../../core/offline/remote_snapshot.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/spot_repository.dart';
import 'local/spot_image_prefetcher.dart';
import 'local/spot_local_data_source.dart';
import 'spot_remote_data_source.dart';

/// Implémentation « offline-first » de [SpotRepository].
///
/// - Spots : affichés depuis la base locale (Drift), que Firestore met à
///   jour en arrière-plan (voir [offlineFirst]).
/// - Avis : lus directement dans Firestore, dont le cache intégré suffit
///   pour relire hors-ligne les avis déjà consultés.
class SpotRepositoryImpl implements SpotRepository {
  SpotRepositoryImpl(this._remote, this._local, [this._images]);

  final SpotRemoteDataSource _remote;
  final SpotLocalDataSource _local;

  /// Optionnel : absent dans les tests qui n'ont pas besoin d'images.
  final SpotImagePrefetcher? _images;

  @override
  Stream<List<Spot>> watchRecentSpots({int limit = 50}) =>
      offlineFirst<List<Spot>>(
        local: _local.watchRecent(limit),
        remote: _remote.watchRecent(limit),
        save: (snapshot) => _saveRecent(snapshot, limit),
        isEmpty: (spots) => spots.isEmpty,
      ).distinct(listEquals).handleError(_rethrowAsFailure);

  /// Le cache Firestore peut être incomplet : il complète la base locale,
  /// mais seul le serveur peut y supprimer des spots.
  Future<void> _saveRecent(
    RemoteSnapshot<List<Spot>> snapshot,
    int limit,
  ) async {
    if (snapshot.isFromCache) return _local.save(snapshot.value);
    await _local.replaceRecent(snapshot.value, limit: limit);
    _prefetchCovers(snapshot.value);
  }

  @override
  Stream<List<Spot>> watchSpotsByAuthor(String authorId) =>
      offlineFirst<List<Spot>>(
        local: _local.watchByAuthor(authorId),
        remote: _remote.watchByAuthor(authorId),
        save: (snapshot) => _saveByAuthor(snapshot, authorId),
        isEmpty: (spots) => spots.isEmpty,
      ).distinct(listEquals).handleError(_rethrowAsFailure);

  /// Même règle que [_saveRecent] : seul le serveur peut supprimer.
  Future<void> _saveByAuthor(
    RemoteSnapshot<List<Spot>> snapshot,
    String authorId,
  ) async {
    if (snapshot.isFromCache) return _local.save(snapshot.value);
    await _local.replaceByAuthor(authorId, snapshot.value);
    _prefetchCovers(snapshot.value);
  }

  /// En arrière-plan : on n'attend pas la fin des téléchargements.
  void _prefetchCovers(List<Spot> spots) =>
      unawaited(_images?.prefetch(spots.map((s) => s.coverUrl).nonNulls));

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
  Future<void> submitReview(String spotId, Review review) =>
      writeWithoutBlocking(() => _remote.setReview(spotId, review));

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
