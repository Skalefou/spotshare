import 'package:cloud_firestore/cloud_firestore.dart';

import '../domain/review.dart';
import '../domain/spot.dart';
import 'spot_dto.dart';

/// Lecture des spots et avis dans Cloud Firestore.
class SpotRemoteDataSource {
  SpotRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _spots =>
      _firestore.collection('spots');

  Stream<List<Spot>> watchRecent(int limit) => _spots
      .orderBy('createdAt', descending: true)
      .limit(limit)
      .snapshots()
      .map(
        (query) => query.docs
            .map((doc) => SpotDto.fromFirestore(doc.id, doc.data()))
            .nonNulls
            .toList(),
      );

  Stream<Spot?> watch(String spotId) => _spots.doc(spotId).snapshots().map(
        (doc) => doc.exists ? SpotDto.fromFirestore(doc.id, doc.data()!) : null,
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

  Future<void> create(Spot spot) =>
      _spots.doc(spot.id).set(SpotDto.toCreateMap(spot));

  Future<void> update(Spot spot) =>
      _spots.doc(spot.id).update(SpotDto.editableFields(spot));
}
