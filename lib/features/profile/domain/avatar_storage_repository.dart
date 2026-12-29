import 'dart:typed_data';

/// Stockage des photos de profil (Firebase Storage en production).
abstract interface class AvatarStorageRepository {
  /// Envoie l'avatar de [uid] et retourne son URL de téléchargement.
  Future<String> uploadAvatar({
    required String uid,
    required Uint8List bytes,
    required String contentType,
  });
}
