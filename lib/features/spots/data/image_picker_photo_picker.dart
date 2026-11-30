import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

import '../domain/photo_picker.dart';

/// Photo depuis l'appareil photo ou la galerie (package `image_picker`).
class ImagePickerPhotoPicker implements PhotoPicker {
  ImagePickerPhotoPicker([ImagePicker? picker])
      : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Taille maximale : suffisante pour un plein écran, et ~300 Ko en JPEG
  /// au lieu de plusieurs Mo (upload plus rapide, moins de data mobile).
  static const double _maxDimension = 1600;

  @override
  Future<Uint8List?> pick(PhotoSource source) async {
    final file = await _picker.pickImage(
      source: switch (source) {
        PhotoSource.camera => ImageSource.camera,
        PhotoSource.gallery => ImageSource.gallery,
      },
      maxWidth: _maxDimension,
      maxHeight: _maxDimension,
      imageQuality: 80,
    );
    return file?.readAsBytes();
  }
}
