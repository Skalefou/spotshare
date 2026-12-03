/// Zone de l'écran d'où part le partage (en pixels logiques).
///
/// Obligatoire sur iPad : la feuille de partage s'y affiche en « popover »
/// accroché au bouton. Un record plutôt que `Rect` : le domaine ne dépend
/// pas de Flutter.
typedef ShareOrigin = ({double left, double top, double width, double height});

/// Feuille de partage native du système (Android / iOS).
abstract interface class ShareService {
  Future<void> shareText(String text, {String? subject, ShareOrigin? origin});
}
