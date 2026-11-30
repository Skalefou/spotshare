import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/data/firestore_failure_mapper.dart';
import '../domain/comment.dart';
import '../domain/social_repositories.dart';

/// Favoris stockés dans `users/{uid}/favorites/{spotId}`.
///
/// Firestore applique d'abord chaque écriture dans son cache local et
/// notifie aussitôt les flux : le cœur change instantanément à l'écran,
/// même hors-ligne (« latency compensation »), puis l'écriture est envoyée
/// au serveur. Pas besoin de gérer un état optimiste à la main.
class FirestoreFavoriteRepository implements FavoriteRepository {
  FirestoreFavoriteRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _favorites(String uid) =>
      _firestore.collection('users').doc(uid).collection('favorites');

  @override
  Stream<Set<String>> watchFavoriteSpotIds(String uid) => _favorites(uid)
      .snapshots()
      .map((query) => {for (final doc in query.docs) doc.id})
      .handleError((Object e) => throw mapFirestoreError(e));

  @override
  Future<void> addFavorite(String uid, String spotId) => _guard(
        () => _favorites(uid)
            .doc(spotId)
            .set({'createdAt': FieldValue.serverTimestamp()}),
      );

  @override
  Future<void> removeFavorite(String uid, String spotId) =>
      _guard(() => _favorites(uid).doc(spotId).delete());
}

/// Commentaires stockés dans `spots/{spotId}/comments/{commentId}`.
class FirestoreCommentRepository implements CommentRepository {
  FirestoreCommentRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// Nombre max de commentaires chargés (les plus récents).
  static const int _limit = 100;

  CollectionReference<Map<String, dynamic>> _comments(String spotId) =>
      _firestore.collection('spots').doc(spotId).collection('comments');

  @override
  Stream<List<Comment>> watchComments(String spotId) => _comments(spotId)
      .orderBy('createdAt', descending: true)
      .limit(_limit)
      .snapshots()
      .map(
        (query) => [
          for (final doc in query.docs) _fromFirestore(doc.id, doc.data()),
        ].reversed.toList(),
      )
      .handleError((Object e) => throw mapFirestoreError(e));

  @override
  Future<void> addComment(String spotId, Comment comment) =>
      _guard(() => _comments(spotId).add({
            'authorId': comment.authorId,
            'authorName': comment.authorName,
            'authorAvatarUrl': comment.authorAvatarUrl,
            'text': comment.text,
            'createdAt': FieldValue.serverTimestamp(),
          }));

  @override
  Future<void> deleteComment(String spotId, String commentId) =>
      _guard(() => _comments(spotId).doc(commentId).delete());

  static Comment _fromFirestore(String id, Map<String, dynamic> data) =>
      Comment(
        id: id,
        authorId: data['authorId'] as String? ?? '',
        authorName: data['authorName'] as String? ?? '',
        authorAvatarUrl: data['authorAvatarUrl'] as String?,
        text: data['text'] as String? ?? '',
        // `null` tant que le serveur n'a pas confirmé l'écriture locale.
        createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
            DateTime.now(),
      );
}

Future<void> _guard(Future<void> Function() action) async {
  try {
    await action();
  } on Object catch (error) {
    throw mapFirestoreError(error);
  }
}
