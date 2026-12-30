import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import 'drawing_controller.dart';

/// Choix de la couleur et de l'épaisseur du pinceau.
class DrawingToolbar extends StatelessWidget {
  const DrawingToolbar({required this.drawing, super.key});

  final DrawingController drawing;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Seule la barre d'outils écoute le contrôleur ici (sélection).
    return ListenableBuilder(
      listenable: drawing,
      builder: (context, _) => Padding(
        padding: const EdgeInsets.all(12),
        // Une ligne pour les couleurs, une pour les épaisseurs.
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                for (final MapEntry(key: name, value: color)
                    in DrawingController.palette.entries)
                  _ColorDot(
                    color: color,
                    selected: drawing.color == color,
                    tooltip: l10n.brushColorName(name),
                    onTap: () => drawing.selectColor(color),
                  ),
              ],
            ),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              children: [
                for (final (index, MapEntry(key: name, value: width))
                    in DrawingController.widths.entries.indexed)
                  IconButton(
                    tooltip: l10n.brushSizeName(name),
                    isSelected: drawing.relativeWidth == width,
                    color: Colors.white,
                    selectedIcon: Icon(Icons.circle, size: 10.0 + index * 6),
                    icon: Icon(Icons.circle_outlined, size: 10.0 + index * 6),
                    onPressed: () => drawing.selectWidth(width),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({
    required this.color,
    required this.selected,
    required this.tooltip,
    required this.onTap,
  });

  final Color color;
  final bool selected;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        selected: selected,
        child: GestureDetector(
          onTap: onTap,
          // Pastille de 36 px dans une zone tactile de 48 px.
          behavior: HitTestBehavior.opaque,
          child: SizedBox.square(
            dimension: 48,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected ? Colors.white : Colors.white38,
                    width: selected ? 4 : 1,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
