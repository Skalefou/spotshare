import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../map_providers.dart';

/// Choix du rayon de recherche (1 km, 5 km, 10 km, tous).
class RadiusFilterBar extends ConsumerWidget {
  const RadiusFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(mapRadiusProvider);
    final l10n = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Wrap(
          spacing: 8,
          children: [
            for (final radius in mapRadiusOptions)
              ChoiceChip(
                label: Text(
                  radius == null
                      ? l10n.mapRadiusAll
                      : l10n.mapRadiusKm(radius.round()),
                ),
                selected: radius == selected,
                onSelected: (_) =>
                    ref.read(mapRadiusProvider.notifier).select(radius),
              ),
          ],
        ),
      ),
    );
  }
}
