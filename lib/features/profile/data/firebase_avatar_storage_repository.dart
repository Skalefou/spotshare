import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

import '../../../core/data/firestore_failure_mapper.dart';
import '../domain/avatar_storage_repository.dart';

/// Avatars stockés sous `users/{uid}/avatar/{horodatage}.{ext}`.
///
/// Un nouveau nom à chaque envoi : l'URL change, donc `CachedNetworkImage`
/// affiche bien la nouvelle photo au lieu de l'ancienne gardée en cache.
class FirebaseAvatarStorageRepository implements AvatarStorageRepository {
  FirebaseAvatarStorageRepository(this._storage);

  final FirebaseStorage _storage;

  @override
  Future<String> uploadAvatar({
    required String uid,
    required Uint8List bytes,
    required String contentType,
  }) async {
    final extension = contentType == 'image/png' ? 'png' : 'jpg';
    final name = '${DateTime.now().microsecondsSinceEpoch}.$extension';
    final ref = _storage.ref('users/$uid/avatar/$name');
    try {
      await ref.putData(bytes, SettableMetadata(contentType: contentType));
      return await ref.getDownloadURL();
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }
}
