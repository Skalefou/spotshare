/**
 * Cloud Functions de SpotShare.
 *
 * Logique serveur critique : les clients ne peuvent pas écrire la note
 * d'un spot (règles Firestore) ; seule cette fonction, exécutée avec le
 * SDK Admin, la met à jour. Impossible donc de tricher sur une note.
 */
import { initializeApp } from 'firebase-admin/app';
import { AggregateField, FieldValue, getFirestore } from 'firebase-admin/firestore';
import { logger, setGlobalOptions } from 'firebase-functions/v2';
import { onDocumentWritten } from 'firebase-functions/v2/firestore';
import { HttpsError, onCall } from 'firebase-functions/v2/https';
import { defineSecret } from 'firebase-functions/params';

import { counterDelta } from './counters.js';
import { isValidCoordinates, isValidQuery, Place, toPlaces } from './geocoding.js';
import { toRatingTotals } from './rating.js';

initializeApp();

// Même région que la base Firestore (eur3 → europe-west1).
setGlobalOptions({ region: 'europe-west1', maxInstances: 10 });

/**
 * Recalcule ratingSum / ratingCount du spot à chaque avis écrit
 * (création, modification ou suppression). Voir rating.ts pour le choix
 * du recalcul plutôt que de l'incrément.
 */
export const onReviewWritten = onDocumentWritten(
  'spots/{spotId}/reviews/{authorId}',
  async (event) => {
    const spotRef = getFirestore().doc(`spots/${event.params.spotId}`);
    try {
      // Agrégation côté serveur : Firestore renvoie seulement la somme
      // et le nombre, sans lire chaque avis dans la fonction.
      const snapshot = await spotRef
        .collection('reviews')
        .aggregate({
          sum: AggregateField.sum('rating'),
          count: AggregateField.count(),
        })
        .get();
      const { sum, count } = snapshot.data();
      await spotRef.update({ ...toRatingTotals(sum, count) });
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

// ---------------------------------------------------------------------------
// Géocodage : la clé d'API n'existe que côté serveur (Secret Manager).
// Création : firebase functions:secrets:set GEOCODING_API_KEY
// ---------------------------------------------------------------------------

const geocodingApiKey = defineSecret('GEOCODING_API_KEY');
const GEOAPIFY_URL = 'https://api.geoapify.com/v1/geocode';

/** Appelle Geoapify en ajoutant la clé, et renvoie les lieux trouvés. */
async function geoapify(path: string, params: Record<string, string>): Promise<Place[]> {
  const url = new URL(`${GEOAPIFY_URL}/${path}`);
  for (const [key, value] of Object.entries(params)) {
    url.searchParams.set(key, value);
  }
  url.searchParams.set('format', 'json');
  url.searchParams.set('apiKey', geocodingApiKey.value());

  const response = await fetch(url, { signal: AbortSignal.timeout(8000) });
  if (!response.ok) {
    logger.error('Geocoding failed', { status: response.status });
    throw new HttpsError('unavailable', 'Geocoding service unavailable');
  }
  return toPlaces(await response.json());
}

/** Recherche d'adresse (autocomplétion), réservée aux utilisateurs connectés. */
export const geocodeSearch = onCall(
  { secrets: [geocodingApiKey] },
  async (request) => {
    if (!request.auth) throw new HttpsError('unauthenticated', 'Sign in required');
    const query = request.data?.query;
    if (!isValidQuery(query)) {
      throw new HttpsError('invalid-argument', 'Query must be 3-200 characters');
    }
    const results = await geoapify('autocomplete', {
      text: query.trim(),
      lang: 'fr',
      limit: '5',
    });
    return { results };
  },
);

/** Adresse d'une position GPS (géocodage inverse). */
export const geocodeReverse = onCall(
  { secrets: [geocodingApiKey] },
  async (request) => {
    if (!request.auth) throw new HttpsError('unauthenticated', 'Sign in required');
    const { lat, lng } = request.data ?? {};
    if (!isValidCoordinates(lat, lng)) {
      throw new HttpsError('invalid-argument', 'Invalid coordinates');
    }
    const [first] = await geoapify('reverse', {
      lat: String(lat),
      lon: String(lng),
      lang: 'fr',
    });
    return { label: first?.label ?? null };
  },
);
