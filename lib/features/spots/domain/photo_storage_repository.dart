import 'dart:typed_data';

/// Stockage des photos (Firebase Storage en production).
abstract interface class PhotoStorageRepository {
  /// Envoie une photo et retourne son URL de téléchargement.
  Future<String> upload({
    required String uid,
    required String spotId,
    required Uint8List bytes,
    required String contentType,
  });

  /// Supprime une photo qui n'est plus utilisée.
  Future<void> delete(String url);
}
