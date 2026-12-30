import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/spots/data/local/cached_spots_table.dart';
import '../../features/spots/data/pending/pending_spots_tables.dart';
import '../../features/spots/domain/pending_spot.dart';
import '../../features/spots/domain/spot_category.dart';
import 'converters.dart';

part 'app_database.g.dart';

/// Base SQLite de l'application (package Drift).
///
/// Drift génère les requêtes typées et des flux : une requête `watch()`
/// réémet son résultat à chaque écriture dans les tables concernées.
@DriftDatabase(tables: [CachedSpots, PendingSpots, PendingPhotos])
class AppDatabase extends _$AppDatabase {
  /// [executor] permet aux tests d'utiliser une base en mémoire.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'spotshare'));

  /// À augmenter (avec une migration) à chaque changement de table une
  /// fois l'application publiée.
  @override
  int get schemaVersion => 1;

  /// L'envoi en tâche de fond ouvre sa propre connexion au même fichier.
  /// Si l'autre est en train d'écrire, on patiente au lieu d'échouer avec
  /// « database is locked ».
  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (_) => customStatement('PRAGMA busy_timeout = 5000'),
  );
}
