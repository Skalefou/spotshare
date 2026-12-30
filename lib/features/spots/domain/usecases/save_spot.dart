import '../../../../core/connectivity/connectivity_service.dart';
import '../../../../core/error/failure.dart';
import '../pending_spot_repository.dart';
import '../photo_storage_repository.dart';
import '../spot.dart';
import '../spot_draft.dart';
import '../spot_photo.dart';
import '../spot_repository.dart';
import '../spot_validators.dart';
import 'sync_pending_spots.dart';

/// Spot enregistré. `isPending` : gardé sur l'appareil, il sera publié
/// automatiquement au retour du réseau.
typedef SavedSpot = ({String id, bool isPending});

/// Crée un nouveau spot ou enregistre les modifications d'un spot existant.
///
/// - **Création** : le spot passe toujours par la file d'attente locale,
///   puis on tente de le publier. Avec ou sans réseau, le chemin est le
///   même, et une coupure en plein envoi ne fait rien perdre.
/// - **Édition** : nécessite le réseau (deux versions modifiées chacune de
///   leur côté seraient difficiles à fusionner).
class SaveSpot {
  const SaveSpot(
    this._spots,
    this._photos,
    this._pending,
    this._sync,
    this._connectivity,
  );

  final SpotRepository _spots;
  final PhotoStorageRepository _photos;
  final PendingSpotRepository _pending;
  final SyncPendingSpots _sync;
  final ConnectivityService _connectivity;

  Future<SavedSpot> call({
    required SpotDraft draft,
    required String authorId,
    required String authorName,
    Spot? existing,
  }) async {
    if (!SpotValidators.isValid(draft)) {
      throw const ValidationFailure('invalid spot draft');
    }
    return existing == null
        ? _create(draft, authorId, authorName)
        : _update(draft, existing);
  }

  Future<SavedSpot> _create(
    SpotDraft draft,
    String authorId,
    String authorName,
  ) async {
    final spot = Spot(
      id: _spots.newSpotId(),
      title: draft.title.trim(),
      description: draft.description.trim(),
      category: draft.category!,
      address: draft.address.trim(),
      position: draft.position!,
      authorId: authorId,
      authorName: authorName,
      createdAt: DateTime.now(),
      tags: draft.tags,
    );
    // Les photos d'un nouveau spot viennent toutes de l'appareil.
    await _pending.add(spot, draft.photos.whereType<LocalPhoto>().toList());
    if (!await _connectivity.isOnline()) return (id: spot.id, isPending: true);
    try {
      await _sync.publish(spot.id);
      return (id: spot.id, isPending: false);
    } on NetworkFailure {
      // Connecté mais serveur injoignable, ou coupure pendant l'envoi.
      return (id: spot.id, isPending: true);
    } on Object {
      // Refusé par le serveur : le formulaire est encore à l'écran pour
      // corriger, inutile de garder une copie dans la file.
      await _pending.remove(spot.id);
      rethrow;
    }
  }

  /// Envoi des nouvelles photos → écriture du document → suppression des
  /// photos retirées (best effort).
  Future<SavedSpot> _update(SpotDraft draft, Spot existing) async {
    // Vérifié d'abord : sans réseau, Firestore attendrait indéfiniment.
    if (!await _connectivity.isOnline()) throw const NetworkFailure();

    // Envoi séquentiel : simple, et l'ordre des photos est conservé.
    final photoUrls = <String>[];
    for (final photo in draft.photos) {
      photoUrls.add(switch (photo) {
        RemotePhoto(:final url) => url,
        LocalPhoto(:final bytes, :final contentType) => await _photos.upload(
          uid: existing.authorId,
          spotId: existing.id,
          bytes: bytes,
          contentType: contentType,
        ),
      });
    }
    await _spots.updateSpot(
      existing.copyWith(
        title: draft.title.trim(),
        description: draft.description.trim(),
        category: draft.category!,
        address: draft.address.trim(),
        position: draft.position!,
        photoUrls: photoUrls,
        tags: draft.tags,
      ),
    );
    // Les photos retirées sont supprimées du stockage. Un échec ici
    // ne doit pas faire échouer l'enregistrement du spot.
    for (final url in existing.photoUrls.where((u) => !photoUrls.contains(u))) {
      await _photos.delete(url).catchError((Object _) {});
    }
    return (id: existing.id, isPending: false);
  }
}
