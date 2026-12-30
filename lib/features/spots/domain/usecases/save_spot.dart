import '../../../../core/connectivity/connectivity_service.dart';
import '../../../../core/error/failure.dart';
import '../pending_spot_repository.dart';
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
/// Dans les deux cas, le spot passe par la file d'attente locale, puis on
/// tente de le publier. Avec ou sans réseau, le chemin est le même, et une
/// coupure en plein envoi ne fait rien perdre.
///
/// Seul l'auteur peut modifier son spot : s'il le modifie depuis deux
/// appareils, la dernière version envoyée l'emporte.
class SaveSpot {
  const SaveSpot(
    this._spots,
    this._pending,
    this._sync,
    this._connectivity,
  );

  final SpotRepository _spots;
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
    await _pending.add(spot, draft.photos);
    return _publish(spot.id);
  }

  Future<SavedSpot> _update(SpotDraft draft, Spot existing) async {
    final keptUrls = {
      for (final photo in draft.photos)
        if (photo is RemotePhoto) photo.url,
    };
    await _sync.enqueueEdit(
      existing.copyWith(
        title: draft.title.trim(),
        description: draft.description.trim(),
        category: draft.category!,
        address: draft.address.trim(),
        position: draft.position!,
        tags: draft.tags,
      ),
      draft.photos,
      removedPhotoUrls: [
        for (final url in existing.photoUrls)
          if (!keptUrls.contains(url)) url,
      ],
    );
    return _publish(existing.id);
  }

  /// Tente de publier tout de suite le spot qui vient d'être mis en file.
  Future<SavedSpot> _publish(String spotId) async {
    if (!await _connectivity.isOnline()) return (id: spotId, isPending: true);
    try {
      await _sync.publish(spotId);
      return (id: spotId, isPending: false);
    } on NetworkFailure {
      // Connecté mais serveur injoignable, ou coupure pendant l'envoi.
      return (id: spotId, isPending: true);
    } on Object {
      // Refusé par le serveur : le formulaire est encore à l'écran pour
      // corriger, inutile de garder une copie dans la file.
      await _pending.remove(spotId);
      rethrow;
    }
  }
}
