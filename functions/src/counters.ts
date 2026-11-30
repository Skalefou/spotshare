/**
 * Variation d'un compteur quand un document est créé (+1), supprimé (-1)
 * ou simplement modifié (0). Fonction pure, testée sans Firebase.
 */
export function counterDelta(existedBefore: boolean, existsAfter: boolean): number {
  return (existsAfter ? 1 : 0) - (existedBefore ? 1 : 0);
}
