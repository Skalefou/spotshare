import 'dart:typed_data';

/// Photo d'un spot dans le formulaire : soit déjà en ligne, soit prise
/// sur l'appareil et pas encore envoyée.
///
/// `sealed` (Dart 3) : un `switch` sur une [SpotPhoto] doit traiter les
/// deux cas, sinon le code ne compile pas.
sealed class SpotPhoto {
  const SpotPhoto();
}

/// Photo déjà stockée (édition d'un spot existant).
final class RemotePhoto extends SpotPhoto {
  const RemotePhoto(this.url);

  final String url;
}

/// Photo locale (appareil photo ou galerie, éventuellement annotée).
final class LocalPhoto extends SpotPhoto {
  const LocalPhoto(this.bytes, {this.contentType = 'image/jpeg'});

  final Uint8List bytes;
  final String contentType;
}
