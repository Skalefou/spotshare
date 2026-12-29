/**
 * Note d'un spot, recalculée à partir de TOUS ses avis.
 *
 * Pourquoi recalculer plutôt qu'appliquer une différence (+4, -1…) ?
 * - les déclencheurs Firestore peuvent être livrés deux fois : un
 *   `increment` compterait alors l'avis en double ;
 * - les avis écrits quand la fonction n'était pas déployée seraient
 *   oubliés pour toujours.
 * Un recalcul est idempotent : il « répare » la note à chaque avis écrit.
 * Il coûte une requête d'agrégation (sum + count), lue côté serveur.
 */
export interface RatingTotals {
  ratingSum: number;
  ratingCount: number;
}

/**
 * Met en forme le résultat de l'agrégation Firestore. `sum` vaut `null`
 * quand il n'y a aucun avis (Firestore ne renvoie pas 0).
 */
export function toRatingTotals(
  sum: number | null | undefined,
  count: number,
): RatingTotals {
  return { ratingSum: count === 0 ? 0 : (sum ?? 0), ratingCount: count };
}
