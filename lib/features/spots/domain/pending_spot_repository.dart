import 'dart:typed_data';

import 'pending_spot.dart';
import 'spot.dart';
import 'spot_photo.dart';

/// File d'attente locale des spots à publier (« outbox »).
///
/// Elle survit à la fermeture de l'application. Chaque méthode de lecture
/// est limitée à un auteur : si un autre compte se connecte sur le même
/// téléphone, il ne publie pas les spots du précédent.
abstract interface class PendingSpotRepository {
  /// Spots en attente de [authorId], du plus ancien au plus récent.
  Stream<List<PendingSpot>> watchPending(String authorId);

  /// Fait réémettre [watchPending] : la tâche de fond a pu publier des
  /// spots pendant que l'application était en arrière-plan.
  void refresh();

  Future<List<PendingSpot>> getPending(String authorId);

  /// `null` si le spot n'est pas (ou plus) en attente.
  Future<PendingSpot?> find(String spotId);

  /// Ajoute une création ou une modification ([isEdit]). Une modification
  /// remplace celle du même spot qui attendait déjà.
  Future<void> add(
    Spot spot,
    List<SpotPhoto> photos, {
    bool isEdit = false,
    List<String> removedPhotoUrls = const [],
  });

  /// Contenu d'une photo qui a un fichier (`filePath` non `null`).
  Future<Uint8List> readPhoto(PendingPhoto photo);

  Future<void> markPhotoUploaded(PendingPhoto photo, String url);

  Future<void> setStatus(String spotId, PendingSpotStatus status);

  /// Retire le spot de la file et supprime ses photos de l'appareil.
  Future<void> remove(String spotId);
}
