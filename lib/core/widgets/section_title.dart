import 'package:material_ui/material_ui.dart';

/// Titre d'une section, annoncé comme « titre » par TalkBack et VoiceOver :
/// l'utilisateur peut passer d'une section à l'autre sans tout écouter.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {this.style, this.textAlign, super.key});

  final String text;

  /// `titleMedium` par défaut.
  final TextStyle? style;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        text,
        style: style ?? Theme.of(context).textTheme.titleMedium,
        textAlign: textAlign,
      ),
    );
  }
}
