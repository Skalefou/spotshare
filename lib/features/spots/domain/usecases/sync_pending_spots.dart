import '../../../../core/error/failure.dart';
import '../pending_spot.dart';
import '../pending_spot_repository.dart';
import '../photo_storage_repository.dart';
import '../spot_repository.dart';

/// Publie les spots de la file d'attente : envoi des photos, création du
/// document, puis retrait de la file.
///
/// Une seule instance dans l'application : elle garantit qu'un même spot
/// n'est jamais envoyé deux fois en parallèle (voir [_oneAtATime]).
class SyncPendingSpots {
  SyncPendingSpots(this._pending, this._spots, this._photos);

  final PendingSpotRepository _pending;
  final SpotRepository _spots;
  final PhotoStorageRepository _photos;

  /// Fin de l'opération en cours (déjà terminée au départ).
  Future<void> _previous = Future<void>.value();

  /// Publie tous les spots en attente de [authorId] et retourne le nombre
  /// de spots publiés.
  Future<int> call(String authorId) => _oneAtATime(() async {
    var published = 0;
    for (final pending in await _pending.getPending(authorId)) {
      if (pending.status == PendingSpotStatus.failed) continue;
      try {
        await _publish(pending);
        published++;
      } on NetworkFailure {
        // Plus de réseau : inutile d'essayer les suivants. Ils restent en
        // attente jusqu'à la prochaine synchronisation.
        break;
      } on Object {
        // Refusé par le serveur : ce spot attend une décision de
        // l'utilisateur, mais il ne bloque pas les autres.
        await _pending.setStatus(pending.spot.id, PendingSpotStatus.failed);
      }
    }
    return published;
  });

  /// Publie un seul spot. Les erreurs sont transmises à l'appelant.
  Future<void> publish(String spotId) => _oneAtATime(() async {
    final pending = await _pending.find(spotId);
    // Absent : il vient d'être publié par une synchronisation.
    if (pending != null) await _publish(pending);
  });

  Future<void> _publish(PendingSpot pending) async {
    final spot = pending.spot;
    final photoUrls = <String>[];
    for (final photo in pending.photos) {
      photoUrls.add(photo.uploadedUrl ?? await _upload(photo, spot.authorId));
    }
    await _spots.createSpot(spot.copyWith(photoUrls: photoUrls));
    await _pending.remove(spot.id);
  }

  Future<String> _upload(PendingPhoto photo, String authorId) async {
    final url = await _photos.upload(
      uid: authorId,
      spotId: photo.spotId,
      bytes: await _pending.readPhoto(photo),
      contentType: photo.contentType,
    );
    await _pending.markPhotoUploaded(photo, url);
    return url;
  }

  /// Exécute [action] une fois l'opération précédente terminée, qu'elle
  /// ait réussi ou non.
  Future<T> _oneAtATime<T>(Future<T> Function() action) {
    final result = _previous.then((_) => action());
    _previous = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }
}
