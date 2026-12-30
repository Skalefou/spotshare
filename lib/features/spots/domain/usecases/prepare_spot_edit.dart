import '../pending_spot_repository.dart';
import '../spot.dart';
import '../spot_photo.dart';

/// Contenu de départ du formulaire d'édition.
typedef SpotEdit = ({Spot spot, List<SpotPhoto> photos});

/// Prépare l'édition d'un spot publié.
///
/// Si une modification attend déjà le réseau, on repart d'elle : sinon, la
/// nouvelle, basée sur l'ancienne version, l'effacerait.
class PrepareSpotEdit {
  const PrepareSpotEdit(this._pending);

  final PendingSpotRepository _pending;

  Future<SpotEdit> call(Spot published) async {
    final pending = await _pending.find(published.id);
    if (pending == null || !pending.isEdit) {
      return (
        spot: published,
        photos: [for (final url in published.photoUrls) RemotePhoto(url)],
      );
    }
    return (
      // Les photos restent celles du spot publié : c'est par rapport à
      // elles que `SaveSpot` sait lesquelles ont été retirées.
      spot: pending.spot.copyWith(photoUrls: published.photoUrls),
      photos: [
        for (final photo in pending.photos)
          switch (photo.uploadedUrl) {
            final url? => RemotePhoto(url),
            null => LocalPhoto(
              await _pending.readPhoto(photo),
              contentType: photo.contentType,
            ),
          },
      ],
    );
  }
}
