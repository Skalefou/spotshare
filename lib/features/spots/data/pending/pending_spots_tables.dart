import 'package:drift/drift.dart';

import '../../../../core/database/converters.dart';
import '../../domain/pending_spot.dart';
import '../../domain/spot_category.dart';

/// Spots créés ou modifiés hors-ligne, en attente de publication.
@DataClassName('PendingSpotRow')
class PendingSpots extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => textEnum<SpotCategory>()();
  TextColumn get address => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  TextColumn get tags => text().map(const StringListConverter())();
  TextColumn get status => textEnum<PendingSpotStatus>()();
  BoolColumn get isEdit => boolean()();
  TextColumn get removedPhotoUrls => text().map(const StringListConverter())();
  IntColumn get createdAt => integer().map(const MillisecondsConverter())();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Photos de ces spots. Seul le nom du fichier est en base : l'image
/// elle-même est sur le disque (SQLite est lent avec de gros binaires).
@DataClassName('PendingPhotoRow')
class PendingPhotos extends Table {
  TextColumn get spotId => text()();
  IntColumn get position => integer()();

  /// `null` : photo déjà en ligne, aucun fichier local.
  TextColumn get fileName => text().nullable()();
  TextColumn get contentType => text()();
  TextColumn get uploadedUrl => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {spotId, position};
}
