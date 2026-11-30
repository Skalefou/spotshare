import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

/// Points indiquant la page courante d'un carrousel.
///
/// Reçoit un [ValueListenable] : seul cet indicateur se reconstruit quand
/// on change de photo, pas le carrousel ni la fiche.
class PageIndicator extends StatelessWidget {
  const PageIndicator({required this.count, required this.page, super.key});

  final int count;
  final ValueListenable<int> page;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: page,
      builder: (context, current, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == current ? 18 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: i == current ? 1 : 0.6),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
