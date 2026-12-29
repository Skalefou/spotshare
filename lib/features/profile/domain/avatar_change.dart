import 'dart:typed_data';

/// Ce que l'utilisateur a fait de sa photo de profil dans le formulaire.
///
/// Classe scellée : le `switch` du use case doit traiter les 3 cas, le
/// compilateur le vérifie.
sealed class AvatarChange {
  const AvatarChange();
}

/// Photo inchangée.
final class KeepAvatar extends AvatarChange {
  const KeepAvatar();
}

/// Nouvelle photo choisie sur l'appareil, pas encore envoyée.
final class ReplaceAvatar extends AvatarChange {
  const ReplaceAvatar(this.bytes, {this.contentType = 'image/jpeg'});

  final Uint8List bytes;
  final String contentType;
}

/// Photo retirée : l'initiale du nom s'affiche à la place.
final class RemoveAvatar extends AvatarChange {
  const RemoveAvatar();
}
