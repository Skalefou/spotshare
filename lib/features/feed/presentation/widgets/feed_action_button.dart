import 'package:material_ui/material_ui.dart';

import 'feed_overlay_style.dart';

/// Bouton de la barre d'actions du feed : icône + petit libellé dessous.
class FeedActionButton extends StatelessWidget {
  const FeedActionButton({
    required this.icon,
    required this.label,
    this.onPressed,
    this.tooltip,
    this.semanticsLabel,
    super.key,
  });

  /// Widget plutôt qu'IconData : permet d'y mettre le `FavoriteButton`.
  final Widget icon;
  final String label;
  final VoidCallback? onPressed;
  final String? tooltip;

  /// Lu à la place de [label] par le lecteur d'écran (« 3 commentaires » au
  /// lieu de « 3 »). Sans valeur, [label] est ignoré : le bouton annonce
  /// déjà la même chose avec son `tooltip`.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    // Bouton et compteur lus ensemble : « Commentaires, 3 commentaires ».
    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onPressed == null)
            icon
          else
            IconButton(
              iconSize: 30,
              tooltip: tooltip,
              color: FeedOverlayStyle.foreground,
              onPressed: onPressed,
              icon: icon,
            ),
          ExcludeSemantics(
            excluding: semanticsLabel == null,
            child: Text(
              label,
              semanticsLabel: semanticsLabel,
              style: FeedOverlayStyle.apply(
                Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
