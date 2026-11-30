/// Catégories de spots proposées par l'application (cf. sujet).
/// Stockées en base par leur `name` (ex. "streetArt").
enum SpotCategory {
  cafe,
  viewpoint,
  streetArt,
  restaurant,
  park;

  /// Valeur inconnue (ancienne version, donnée corrompue) → `null`.
  static SpotCategory? tryParse(String value) {
    for (final category in values) {
      if (category.name == value) return category;
    }
    return null;
  }
}
