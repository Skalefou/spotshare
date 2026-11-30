import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/geo_position.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/spot_category.dart';

/// Mapping document Firestore `spots/{id}` ↔ entité [Spot].
///
/// Le DTO absorbe les particularités de Firestore (GeoPoint, Timestamp,
/// champs manquants) pour que le domaine reste en Dart pur.
abstract final class SpotDto {
  /// Retourne `null` si le document est inexploitable (catégorie inconnue) :
  /// on préfère masquer un spot que faire planter tout le feed.
  static Spot? fromFirestore(String id, Map<String, dynamic> data) {
    final category = SpotCategory.tryParse(data['category'] as String? ?? '');
    final location = data['location'] as GeoPoint?;
    if (category == null || location == null) return null;
    return Spot(
      id: id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      category: category,
      address: data['address'] as String? ?? '',
      position: GeoPosition(
        latitude: location.latitude,
        longitude: location.longitude,
      ),
      authorId: data['authorId'] as String? ?? '',
      authorName: data['authorName'] as String? ?? '',
      photoUrls: _stringList(data['photoUrls']),
      tags: _stringList(data['tags']),
      ratingSum: (data['ratingSum'] as num?)?.toInt() ?? 0,
      ratingCount: (data['ratingCount'] as num?)?.toInt() ?? 0,
      favoriteCount: (data['favoriteCount'] as num?)?.toInt() ?? 0,
      commentCount: (data['commentCount'] as num?)?.toInt() ?? 0,
      createdAt: _date(data['createdAt']),
    );
  }

  /// Champs modifiables par l'auteur (création et édition).
  static Map<String, Object?> editableFields(Spot spot) => {
        'title': spot.title,
        'description': spot.description,
        'category': spot.category.name,
        'address': spot.address,
        'location': GeoPoint(spot.position.latitude, spot.position.longitude),
        'photoUrls': spot.photoUrls,
        'tags': spot.tags,
      };

  /// Document complet à la création : compteurs à 0 (les règles l'exigent)
  /// et date fixée par le serveur.
  static Map<String, Object?> toCreateMap(Spot spot) => {
        ...editableFields(spot),
        'authorId': spot.authorId,
        'authorName': spot.authorName,
        'ratingSum': 0,
        'ratingCount': 0,
        'favoriteCount': 0,
        'commentCount': 0,
        'createdAt': FieldValue.serverTimestamp(),
      };

  static List<String> _stringList(Object? value) =>
      List<String>.from(value as List<dynamic>? ?? const <String>[]);
}

/// Mapping document `spots/{spotId}/reviews/{authorId}` ↔ [Review].
abstract final class ReviewDto {
  static Review? fromFirestore(String authorId, Map<String, dynamic> data) {
    final rating = (data['rating'] as num?)?.toInt() ?? 0;
    if (rating < 1 || rating > 5) return null;
    return Review(
      authorId: authorId,
      authorName: data['authorName'] as String? ?? '',
      authorAvatarUrl: data['authorAvatarUrl'] as String?,
      rating: rating,
      comment: data['comment'] as String? ?? '',
      createdAt: _date(data['createdAt']),
    );
  }

  /// Document écrit (la date est fixée par le serveur, l'id = l'auteur).
  static Map<String, Object?> toFirestore(Review review) => {
        'authorName': review.authorName,
        'authorAvatarUrl': review.authorAvatarUrl,
        'rating': review.rating,
        'comment': review.comment,
        'createdAt': FieldValue.serverTimestamp(),
      };
}

/// Un `serverTimestamp()` vaut `null` tant que l'écriture locale n'a pas
/// été confirmée par le serveur : on affiche alors « maintenant ».
DateTime _date(Object? value) =>
    value is Timestamp ? value.toDate() : DateTime.now();
