import 'package:material_ui/material_ui.dart';

/// Textes et icônes posés sur une photo : toujours blancs, avec une ombre
/// pour rester lisibles quel que soit le thème et la photo.
abstract final class FeedOverlayStyle {
  static const Color foreground = Colors.white;

  static const List<Shadow> shadows = [
    Shadow(blurRadius: 8, color: Colors.black54),
  ];

  static TextStyle? apply(TextStyle? style) =>
      style?.copyWith(color: foreground, shadows: shadows);
}
