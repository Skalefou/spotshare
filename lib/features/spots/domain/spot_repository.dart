import 'review.dart';
import 'spot.dart';

/// Contrat d'accès aux spots. Les flux émettent à chaque modification
/// (temps réel Firestore, puis cache local en mode hors-ligne).
abstract interface class SpotRepository {
  /// Spots les plus récents.
  Stream<List<Spot>> watchRecentSpots({int limit = 50});

  /// Tous les spots créés par [authorId], du plus récent au plus ancien.
  Stream<List<Spot>> watchSpotsByAuthor(String authorId);

  /// Un spot précis (`null` s'il n'existe pas / a été supprimé).
  Stream<Spot?> watchSpot(String spotId);

  /// Avis d'un spot, du plus récent au plus ancien.
  Stream<List<Review>> watchReviews(String spotId);

  /// Avis de l'utilisateur [uid] sur ce spot (`null` s'il n'a pas noté).
  Stream<Review?> watchUserReview(String spotId, String uid);

  /// Réserve un identifiant pour un nouveau spot (utile pour ranger ses
  /// photos avant de créer le document).
  String newSpotId();

  /// Crée le spot. La date et les compteurs sont fixés côté serveur.
  /// Sans effet si un spot avec cet id existe déjà (renvoi sans risque).
  Future<void> createSpot(Spot spot);

  /// Met à jour les champs éditables d'un spot existant.
  Future<void> updateSpot(Spot spot);

  /// Crée ou remplace l'avis de son auteur (un avis par personne).
  Future<void> submitReview(String spotId, Review review);
}
