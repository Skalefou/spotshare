import 'dart:typed_data';

enum PhotoSource { camera, gallery }

/// Prise ou sélection d'une photo sur l'appareil.
/// Interface : remplaçable par un faux dans les tests.
abstract interface class PhotoPicker {
  /// `null` si l'utilisateur annule. La photo est réduite pour tenir dans
  /// un carré de [maxDimension] pixels (moins lourde à envoyer).
  Future<Uint8List?> pick(PhotoSource source, {double maxDimension = 1600});
}
