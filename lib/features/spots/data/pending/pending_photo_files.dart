import 'dart:io';
import 'dart:typed_data';

/// Fichiers des photos en attente d'envoi, rangés par spot :
/// `<racine>/<spotId>/<position>.jpg`.
class PendingPhotoFiles {
  PendingPhotoFiles(this._root);

  /// Dossier racine, demandé à chaque fois : sur iOS, le chemin absolu de
  /// l'application change à chaque mise à jour. C'est aussi pour ça que
  /// la base ne stocke que le chemin relatif renvoyé par [write].
  final Future<Directory> Function() _root;

  Future<String> write({
    required String spotId,
    required int position,
    required Uint8List bytes,
    required String contentType,
  }) async {
    final extension = contentType == 'image/png' ? 'png' : 'jpg';
    final fileName = '$spotId/$position.$extension';
    final file = File(await pathOf(fileName));
    await file.create(recursive: true);
    // flush : le fichier est vraiment sur le disque avant de continuer,
    // même si l'application est tuée juste après.
    await file.writeAsBytes(bytes, flush: true);
    return fileName;
  }

  Future<String> pathOf(String fileName) async =>
      '${(await _root()).path}/$fileName';

  Future<void> deleteAll(String spotId) async {
    final directory = Directory(await pathOf(spotId));
    if (await directory.exists()) await directory.delete(recursive: true);
  }
}
