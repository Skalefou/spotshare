import 'package:material_ui/material_ui.dart';

/// Thème Material 3 de l'application, décliné en clair et en sombre.
///
/// Les deux thèmes partent de la même couleur « graine » : Material 3 génère
/// automatiquement une palette cohérente (primary, surface, etc.) pour chaque
/// luminosité. On ne code donc aucune couleur en dur dans les widgets :
/// on lit toujours `Theme.of(context).colorScheme`.
abstract final class AppTheme {
  static const Color _seed = Color(0xFF00897B); // vert-bleu « spot »

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );
    return ThemeData(
      colorScheme: colorScheme,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
      // Les cartes du feed et de la liste partagent le même arrondi.
      cardTheme: const CardThemeData(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }
}
