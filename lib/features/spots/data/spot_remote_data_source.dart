import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/offline/remote_snapshot.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import 'spot_dto.dart';

/// Lecture des spots et avis dans Cloud Firestore.
class SpotRemoteDataSource {
  SpotRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _spots =>
      _firestore.collection('spots');

  /// `includeMetadataChanges` : sans lui, Firestore ne prévient pas quand
  /// le serveur confirme des données déjà lues dans son cache.
  Stream<RemoteSnapshot<List<Spot>>> watchRecent(int limit) => _spots
      .orderBy('createdAt', descending: true)
      .limit(limit)
      .snapshots(includeMetadataChanges: true)
      .map(_toSpots);

  /// Pas de `orderBy` : combiné au `where`, il demanderait un index
  /// composite à déployer. C'est la base locale qui trie.
  Stream<RemoteSnapshot<List<Spot>>> watchByAuthor(String authorId) => _spots
      .where('authorId', isEqualTo: authorId)
      .snapshots(includeMetadataChanges: true)
      .map(_toSpots);

  static RemoteSnapshot<List<Spot>> _toSpots(
    QuerySnapshot<Map<String, dynamic>> query,
  ) => (
    value: query.docs
        .map((doc) => SpotDto.fromFirestore(doc.id, doc.data()))
        .nonNulls
        .toList(),
    isFromCache: query.metadata.isFromCache,
  );

  Stream<RemoteSnapshot<Spot?>> watch(String spotId) => _spots
      .doc(spotId)
      .snapshots(includeMetadataChanges: true)
      .map(
        (doc) => (
          value: doc.exists
              ? SpotDto.fromFirestore(doc.id, doc.data()!)
              : null,
          isFromCache: doc.metadata.isFromCache,
        ),
      );

  Stream<List<Review>> watchReviews(String spotId) => _spots
      .doc(spotId)
      .collection('reviews')
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map(
        (query) => query.docs
            .map((doc) => ReviewDto.fromFirestore(doc.id, doc.data()))
            .nonNulls
            .toList(),
      );

  DocumentReference<Map<String, dynamic>> _review(String spotId, String uid) =>
      _spots.doc(spotId).collection('reviews').doc(uid);

  Stream<Review?> watchUserReview(String spotId, String uid) =>
      _review(spotId, uid).snapshots().map(
            (doc) => doc.exists
                ? ReviewDto.fromFirestore(doc.id, doc.data()!)
                : null,
          );

  Future<void> setReview(String spotId, Review review) =>
      _review(spotId, review.authorId).set(ReviewDto.toFirestore(review));

  String newId() => _spots.doc().id;

  /// Crée le document s'il n'existe pas encore.
  ///
  /// Une transaction plutôt qu'un simple `set`, pour deux raisons :
  /// - renvoyer un spot déjà publié (réponse du serveur perdue) est sans
  ///   effet au lieu d'être refusé par les règles de sécurité ;
  /// - sans réseau, elle échoue, alors que `set` attendrait indéfiniment.
  Future<void> create(Spot spot) =>
      _firestore.runTransaction((transaction) async {
        final document = _spots.doc(spot.id);
        if ((await transaction.get(document)).exists) return;
        transaction.set(document, SpotDto.toCreateMap(spot));
      }, timeout: const Duration(seconds: 15));

  /// Transaction pour la même raison que [create] : sans réseau, elle
  /// échoue (la modification reste dans notre file d'attente) alors
  /// qu'un simple `update` attendrait indéfiniment.
  Future<void> update(Spot spot) =>
      _firestore.runTransaction((transaction) async {
        final document = _spots.doc(spot.id);
        await transaction.get(document);
        transaction.update(document, SpotDto.editableFields(spot));
      }, timeout: const Duration(seconds: 15));
}
