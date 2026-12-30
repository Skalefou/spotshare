import 'package:drift/drift.dart';

import '../../../../core/database/converters.dart';
import '../../domain/spot_category.dart';

/// Copie locale des spots Firestore, lisible sans réseau.
@DataClassName('CachedSpotRow')
class CachedSpots extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => textEnum<SpotCategory>()();
  TextColumn get address => text()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  TextColumn get authorId => text()();
  TextColumn get authorName => text()();
  TextColumn get photoUrls => text().map(const StringListConverter())();
  TextColumn get tags => text().map(const StringListConverter())();
  IntColumn get ratingSum => integer()();
  IntColumn get ratingCount => integer()();
  IntColumn get favoriteCount => integer()();
  IntColumn get commentCount => integer()();
  IntColumn get createdAt => integer().map(const MillisecondsConverter())();

  /// Même id que le document Firestore : réécrire un spot le met à jour
  /// au lieu de le dupliquer.
  @override
  Set<Column<Object>> get primaryKey => {id};
}
