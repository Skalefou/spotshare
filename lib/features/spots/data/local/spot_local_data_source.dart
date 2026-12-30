import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/spot.dart';
import 'cached_spot_mapper.dart';

/// Lecture et écriture des spots dans la base locale.
class SpotLocalDataSource {
  SpotLocalDataSource(this._db);

  final AppDatabase _db;

  Stream<List<Spot>> watchRecent(int limit) {
    final query = _db.select(_db.cachedSpots)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
      ..limit(limit);
    return query.watch().map(
      (rows) => [for (final row in rows) row.toEntity()],
    );
  }

  /// Spots créés par [authorId], du plus récent au plus ancien.
  Stream<List<Spot>> watchByAuthor(String authorId) {
    final query = _db.select(_db.cachedSpots)
      ..where((t) => t.authorId.equals(authorId))
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.watch().map(
      (rows) => [for (final row in rows) row.toEntity()],
    );
  }

  Stream<Spot?> watch(String spotId) {
    final query = _db.select(_db.cachedSpots)
      ..where((t) => t.id.equals(spotId));
    return query.watchSingleOrNull().map((row) => row?.toEntity());
  }

  /// Ajoute les spots, ou les met à jour s'ils sont déjà en cache.
  Future<void> save(List<Spot> spots) => _db.batch(
    (batch) => batch.insertAllOnConflictUpdate(_db.cachedSpots, [
      for (final spot in spots) spot.toCachedRow(),
    ]),
  );

  /// Aligne le cache sur la liste des [limit] spots les plus récents
  /// confirmée par le serveur.
  ///
  /// Un spot en cache absent de cette liste a été supprimé… sauf s'il est
  /// plus ancien que le dernier de la liste : il est alors juste hors de
  /// la fenêtre, et on le garde (fiche déjà consultée).
  Future<void> replaceRecent(List<Spot> spots, {required int limit}) =>
      _db.transaction(() async {
        final ids = [for (final spot in spots) spot.id];
        final deletion = _db.delete(_db.cachedSpots)
          ..where((t) => t.id.isNotIn(ids));
        if (spots.length >= limit) {
          final oldest = spots.last.createdAt.millisecondsSinceEpoch;
          deletion.where((t) => t.createdAt.isBiggerOrEqualValue(oldest));
        }
        await deletion.go();
        await save(spots);
      });

  /// Aligne le cache sur la liste complète des spots de [authorId]
  /// confirmée par le serveur. Les spots des autres auteurs sont conservés.
  Future<void> replaceByAuthor(String authorId, List<Spot> spots) =>
      _db.transaction(() async {
        final ids = [for (final spot in spots) spot.id];
        await (_db.delete(_db.cachedSpots)
              ..where((t) => t.authorId.equals(authorId) & t.id.isNotIn(ids)))
            .go();
        await save(spots);
      });

  Future<void> delete(String spotId) =>
      (_db.delete(_db.cachedSpots)..where((t) => t.id.equals(spotId))).go();
}
