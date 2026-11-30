import 'package:material_ui/material_ui.dart';

import 'feed_overlay_style.dart';

/// Bouton de la barre d'actions du feed : icône + petit libellé dessous.
class FeedActionButton extends StatelessWidget {
  const FeedActionButton({
    required this.icon,
    required this.label,
    this.onPressed,
    this.tooltip,
    super.key,
  });

  /// Widget plutôt qu'IconData : permet d'y mettre le `FavoriteButton`.
  final Widget icon;
  final String label;
  final VoidCallback? onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return Column(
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
        Text(
          label,
          style: FeedOverlayStyle.apply(
            Theme.of(context).textTheme.labelMedium,
          ),
        ),
      ],
    );
  }
}
