import '../../../../core/error/failure.dart';
import '../photo_storage_repository.dart';
import '../spot.dart';
import '../spot_draft.dart';
import '../spot_photo.dart';
import '../spot_repository.dart';
import '../spot_validators.dart';

/// Crée un nouveau spot ou enregistre les modifications d'un spot existant.
///
/// Étapes : validation → envoi des nouvelles photos → écriture du
/// document → suppression des photos retirées (best effort).
class SaveSpot {
  const SaveSpot(this._spots, this._photos);

  final SpotRepository _spots;
  final PhotoStorageRepository _photos;

  /// Retourne l'id du spot enregistré.
  Future<String> call({
    required SpotDraft draft,
    required String authorId,
    required String authorName,
    Spot? existing,
  }) async {
    if (!SpotValidators.isValid(draft)) {
      throw const ValidationFailure('invalid spot draft');
    }
    final spotId = existing?.id ?? _spots.newSpotId();

    // Envoi séquentiel : simple, et l'ordre des photos est conservé.
    final photoUrls = <String>[];
    for (final photo in draft.photos) {
      photoUrls.add(
        switch (photo) {
          RemotePhoto(:final url) => url,
          LocalPhoto(:final bytes, :final contentType) => await _photos.upload(
              uid: authorId,
              spotId: spotId,
              bytes: bytes,
              contentType: contentType,
            ),
        },
      );
    }

    final spot = Spot(
      id: spotId,
      title: draft.title.trim(),
      description: draft.description.trim(),
      category: draft.category!,
      address: draft.address.trim(),
      position: draft.position!,
      authorId: existing?.authorId ?? authorId,
      authorName: existing?.authorName ?? authorName,
      createdAt: existing?.createdAt ?? DateTime.now(),
      photoUrls: photoUrls,
      tags: draft.tags,
    );

    if (existing == null) {
      await _spots.createSpot(spot);
    } else {
      await _spots.updateSpot(spot);
      // Les photos retirées sont supprimées du stockage. Un échec ici
      // ne doit pas faire échouer l'enregistrement du spot.
      for (final url in existing.photoUrls.where((u) => !photoUrls.contains(u))) {
        await _photos.delete(url).catchError((Object _) {});
      }
    }
    return spotId;
  }
}
