/// Télécharge à l'avance les photos des spots récents, pour qu'elles
/// s'affichent hors-ligne même si l'utilisateur ne les a pas encore vues.
class SpotImagePrefetcher {
  SpotImagePrefetcher(this._download);

  /// Enregistre une image dans le cache disque de `CachedNetworkImage`
  /// (ne retélécharge pas une image déjà présente).
  final Future<void> Function(String url) _download;

  /// Limite volontaire : ~20 photos de 300 Ko, soit 6 Mo de données mobiles.
  static const int maxImages = 20;

  final _done = <String>{};
  bool _running = false;

  /// À appeler sans `await` : ne doit jamais retarder l'affichage.
  Future<void> prefetch(Iterable<String> urls) async {
    if (_running) return;
    _running = true;
    // Une par une : le réseau reste disponible pour la photo à l'écran.
    for (final url in urls.take(maxImages)) {
      if (_done.contains(url)) continue;
      try {
        await _download(url);
        _done.add(url);
      } on Object {
        // Simple optimisation : un échec sera retenté au prochain passage.
      }
    }
    _running = false;
  }
}
