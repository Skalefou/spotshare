/**
 * Calcul de la variation de note d'un spot quand un avis change.
 *
 * Fonction pure (sans Firebase) : facile à tester. On ne relit pas tous
 * les avis à chaque fois : on applique seulement la différence
 * avant/après, ce qui coûte une seule écriture quel que soit le
 * nombre d'avis.
 */
export interface RatingDelta {
  sum: number;
  count: number;
}

/** Note valide = entier de 1 à 5 ; tout le reste est ignoré. */
function validRating(value: unknown): number | null {
  return typeof value === 'number' && Number.isInteger(value) &&
    value >= 1 && value <= 5 ? value : null;
}

/**
 * @param before note avant l'écriture (undefined si l'avis est créé)
 * @param after note après l'écriture (undefined si l'avis est supprimé)
 */
export function ratingDelta(before: unknown, after: unknown): RatingDelta {
  const oldRating = validRating(before);
  const newRating = validRating(after);
  return {
    sum: (newRating ?? 0) - (oldRating ?? 0),
    count: (newRating === null ? 0 : 1) - (oldRating === null ? 0 : 1),
  };
}
