import 'package:material_ui/material_ui.dart';

/// Message d'erreur d'un champ personnalisé (photos, catégorie, note…).
///
/// `liveRegion` : le lecteur d'écran l'annonce dès qu'il apparaît, comme
/// pour l'erreur d'un `TextFormField`.
class FieldErrorText extends StatelessWidget {
  const FieldErrorText(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: true,
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
    );
  }
}
