/// Seuils de largeur (en dp) utilisés pour le layout adaptatif.
/// Valeurs alignées sur les « window size classes » de Material 3.
abstract final class Breakpoints {
  /// À partir de cette largeur, on passe en layout tablette (NavigationRail).
  static const double medium = 600;

  /// Grands écrans : rail étendu avec libellés.
  static const double expanded = 840;
}
