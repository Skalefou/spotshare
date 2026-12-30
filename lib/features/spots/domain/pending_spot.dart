import 'package:freezed_annotation/freezed_annotation.dart';

import 'spot.dart';

part 'pending_spot.freezed.dart';

enum PendingSpotStatus {
  /// Sera envoyé automatiquement dès que possible.
  waiting,

  /// Refusé par le serveur : l'utilisateur doit réessayer ou supprimer.
  failed,
}

/// Spot créé sur l'appareil mais pas encore publié.
@freezed
abstract class PendingSpot with _$PendingSpot {
  const factory PendingSpot({
    /// Son `id` est déjà celui du futur document Firestore : un second
    /// envoi du même spot ne peut donc pas créer de doublon.
    required Spot spot,
    required List<PendingPhoto> photos,
    @Default(PendingSpotStatus.waiting) PendingSpotStatus status,
  }) = _PendingSpot;
}

/// Photo d'un [PendingSpot], enregistrée dans un fichier de l'appareil.
@freezed
abstract class PendingPhoto with _$PendingPhoto {
  const factory PendingPhoto({
    required String spotId,

    /// Rang dans la galerie (0 = couverture).
    required int position,
    required String filePath,
    required String contentType,

    /// Renseignée une fois la photo envoyée : si la connexion coupe entre
    /// deux photos, l'envoi reprend où il s'était arrêté.
    String? uploadedUrl,
  }) = _PendingPhoto;
}
