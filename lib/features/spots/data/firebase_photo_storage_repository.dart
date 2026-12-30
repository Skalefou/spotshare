import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../../../core/data/firestore_failure_mapper.dart';
import '../domain/photo_storage_repository.dart';

/// Photos stockées dans Firebase Storage sous
/// `users/{uid}/spots/{spotId}/{horodatage}.{ext}`.
///
/// Le dossier commence par l'uid : les règles Storage peuvent ainsi
/// n'autoriser l'écriture qu'au propriétaire (voir `storage.rules`).
class FirebasePhotoStorageRepository implements PhotoStorageRepository {
  FirebasePhotoStorageRepository(this._storage) {
    // Par défaut, un envoi sans réseau est retenté pendant 10 minutes :
    // on abandonne plus tôt, le spot reste dans la file d'attente locale.
    _storage.setMaxUploadRetryTime(_maxRetryTime);
  }

  static const _maxRetryTime = Duration(seconds: 30);

  final FirebaseStorage _storage;

  @override
  Future<String> upload({
    required String uid,
    required String spotId,
    required Uint8List bytes,
    required String contentType,
  }) async {
    final extension = contentType == 'image/png' ? 'png' : 'jpg';
    final name = '${DateTime.now().microsecondsSinceEpoch}.$extension';
    final ref = _storage.ref('users/$uid/spots/$spotId/$name');
    try {
      await ref.putData(bytes, SettableMetadata(contentType: contentType));
      return await ref.getDownloadURL();
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }

  @override
  Future<void> delete(String url) => _storage.refFromURL(url).delete();
}
