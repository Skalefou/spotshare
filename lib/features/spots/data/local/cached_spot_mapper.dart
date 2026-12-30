import '../../../../core/database/app_database.dart';
import '../../domain/geo_position.dart';
import '../../domain/spot.dart';

/// Mapping ligne SQLite ↔ entité [Spot] (équivalent local de `SpotDto`).
extension CachedSpotRowMapper on CachedSpotRow {
  Spot toEntity() => Spot(
    id: id,
    title: title,
    description: description,
    category: category,
    address: address,
    position: GeoPosition(latitude: latitude, longitude: longitude),
    authorId: authorId,
    authorName: authorName,
    createdAt: createdAt,
    photoUrls: photoUrls,
    tags: tags,
    ratingSum: ratingSum,
    ratingCount: ratingCount,
    favoriteCount: favoriteCount,
    commentCount: commentCount,
  );
}

extension SpotToRowMapper on Spot {
  CachedSpotRow toCachedRow() => CachedSpotRow(
    id: id,
    title: title,
    description: description,
    category: category,
    address: address,
    latitude: position.latitude,
    longitude: position.longitude,
    authorId: authorId,
    authorName: authorName,
    createdAt: createdAt,
    photoUrls: photoUrls,
    tags: tags,
    ratingSum: ratingSum,
    ratingCount: ratingCount,
    favoriteCount: favoriteCount,
    commentCount: commentCount,
  );
}
