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
