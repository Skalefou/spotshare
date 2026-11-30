/**
 * Cloud Functions de SpotShare.
 *
 * Logique serveur critique : les clients ne peuvent pas écrire la note
 * d'un spot (règles Firestore) ; seule cette fonction, exécutée avec le
 * SDK Admin, la met à jour. Impossible donc de tricher sur une note.
 */
import { initializeApp } from 'firebase-admin/app';
import { FieldValue, getFirestore } from 'firebase-admin/firestore';
import { logger, setGlobalOptions } from 'firebase-functions/v2';
import { onDocumentWritten } from 'firebase-functions/v2/firestore';

import { counterDelta } from './counters.js';
import { ratingDelta } from './rating.js';

initializeApp();

// Même région que la base Firestore (eur3 → europe-west1).
setGlobalOptions({ region: 'europe-west1', maxInstances: 10 });

/** Met à jour ratingSum / ratingCount du spot à chaque avis écrit. */
export const onReviewWritten = onDocumentWritten(
  'spots/{spotId}/reviews/{authorId}',
  async (event) => {
    const before = event.data?.before.data()?.rating;
    const after = event.data?.after.data()?.rating;
    const delta = ratingDelta(before, after);
    if (delta.sum === 0 && delta.count === 0) return;

    const spotRef = getFirestore().doc(`spots/${event.params.spotId}`);
    try {
      // increment() est atomique : pas de conflit si deux avis arrivent
      // en même temps.
      await spotRef.update({
        ratingSum: FieldValue.increment(delta.sum),
        ratingCount: FieldValue.increment(delta.count),
      });
    } catch (error) {
      // Le spot a pu être supprimé entre-temps : rien à mettre à jour.
      logger.warn('Rating update skipped', { spotId: event.params.spotId, error });
    }
  },
);

/**
 * Applique +1 / -1 sur un compteur du spot quand un document lié est
 * créé ou supprimé. Factorise favoris et commentaires.
 */
async function updateSpotCounter(
  spotId: string,
  field: 'favoriteCount' | 'commentCount',
  delta: number,
): Promise<void> {
  if (delta === 0) return;
  try {
    await getFirestore().doc(`spots/${spotId}`).update({
      [field]: FieldValue.increment(delta),
    });
  } catch (error) {
    logger.warn('Counter update skipped', { spotId, field, error });
  }
}

/** Nombre de favoris d'un spot (affiché sur le cœur du feed). */
export const onFavoriteWritten = onDocumentWritten(
  'users/{uid}/favorites/{spotId}',
  (event) => updateSpotCounter(
    event.params.spotId,
    'favoriteCount',
    counterDelta(!!event.data?.before.exists, !!event.data?.after.exists),
  ),
);

/** Nombre de commentaires d'un spot. */
export const onCommentWritten = onDocumentWritten(
  'spots/{spotId}/comments/{commentId}',
  (event) => updateSpotCounter(
    event.params.spotId,
    'commentCount',
    counterDelta(!!event.data?.before.exists, !!event.data?.after.exists),
  ),
);
