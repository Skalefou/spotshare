import '../../../spots/domain/spot.dart';
import '../share_service.dart';
import '../spot_links.dart';

/// Partage un spot via la feuille de partage native.
///
/// Le texte est traduit par l'UI : on lui passe [message], qui reçoit le
/// lien à insérer (le domaine ne connaît pas les traductions).
class ShareSpot {
  const ShareSpot(this._service);

  final ShareService _service;

  Future<void> call({
    required Spot spot,
    required String Function(Uri link) message,
    ShareOrigin? origin,
  }) =>
      _service.shareText(
        message(SpotLinks.web(spot.id)),
        subject: spot.title,
        origin: origin,
      );
}
