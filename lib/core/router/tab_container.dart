import 'package:material_ui/material_ui.dart';

/// Affiche l'onglet courant en gardant l'état des autres.
///
/// Remplace le conteneur par défaut de go_router pour ajouter [HeroMode] :
/// un même spot peut être visible dans plusieurs onglets (feed, carte,
/// profil) avec le même tag `Hero`. Sans cela, Flutter prendrait aussi en
/// compte les onglets cachés et trouverait des tags en double.
class TabContainer extends StatelessWidget {
  const TabContainer({
    required this.currentIndex,
    required this.children,
    super.key,
  });

  final int currentIndex;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: currentIndex,
      children: [
        for (final (index, child) in children.indexed)
          HeroMode(
            enabled: index == currentIndex,
            // Met en pause les animations des onglets cachés.
            child: TickerMode(enabled: index == currentIndex, child: child),
          ),
      ],
    );
  }
}
