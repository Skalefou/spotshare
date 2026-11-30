import 'package:freezed_annotation/freezed_annotation.dart';

import 'geo_position.dart';
import 'spot_category.dart';

part 'spot.freezed.dart';

/// Un lieu partagé par la communauté.
@freezed
abstract class Spot with _$Spot {
  const factory Spot({
    required String id,
    required String title,
    required String description,
    required SpotCategory category,
    required String address,
    required GeoPosition position,
    required String authorId,
    required String authorName,
    required DateTime createdAt,
    @Default(<String>[]) List<String> photoUrls,
    @Default(<String>[]) List<String> tags,
    /// Somme et nombre des notes, tenus à jour par une Cloud Function
    /// (jamais par le client) à chaque ajout/modification d'avis.
    @Default(0) int ratingSum,
    @Default(0) int ratingCount,
    /// Compteurs dénormalisés, eux aussi maintenus par Cloud Functions :
    /// le feed les affiche sans compter les documents à chaque carte.
    @Default(0) int favoriteCount,
    @Default(0) int commentCount,
  }) = _Spot;

  const Spot._();

  /// Note moyenne sur 5 (0 si aucun avis).
  double get averageRating => ratingCount == 0 ? 0 : ratingSum / ratingCount;

  String? get coverUrl => photoUrls.isEmpty ? null : photoUrls.first;
}
