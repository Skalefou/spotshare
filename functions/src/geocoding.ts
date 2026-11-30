/**
 * Mise en forme des réponses de l'API Geoapify (fonctions pures, testées).
 * https://apidocs.geoapify.com/docs/geocoding/
 */
export interface Place {
  label: string;
  lat: number;
  lng: number;
}

interface GeoapifyResult {
  formatted?: unknown;
  lat?: unknown;
  lon?: unknown;
}

/** Garde uniquement les résultats complets, au format attendu par l'app. */
export function toPlaces(body: unknown): Place[] {
  const results = (body as { results?: GeoapifyResult[] } | null)?.results;
  if (!Array.isArray(results)) return [];
  return results.flatMap((r) =>
    typeof r.formatted === 'string' &&
    typeof r.lat === 'number' &&
    typeof r.lon === 'number'
      ? [{ label: r.formatted, lat: r.lat, lng: r.lon }]
      : [],
  );
}

/** Requête de recherche valide : texte de 3 à 200 caractères. */
export function isValidQuery(query: unknown): query is string {
  return typeof query === 'string' &&
    query.trim().length >= 3 && query.length <= 200;
}

export function isValidCoordinates(lat: unknown, lng: unknown): boolean {
  return typeof lat === 'number' && typeof lng === 'number' &&
    lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180;
}
