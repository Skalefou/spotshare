import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_widget.dart';
import 'map_providers.dart';
import 'widgets/location_status_banner.dart';
import 'widgets/radius_filter_bar.dart';
import 'widgets/spots_map.dart';

/// Onglet Carte : spots à proximité, filtre par rayon, clustering.
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navMap)),
      body: Stack(
        children: [
          // Seul ce Consumer écoute la liste des spots : changer de rayon
          // ne reconstruit ni l'AppBar ni la barre de filtres.
          Consumer(
            builder: (context, ref, _) => AsyncValueWidget(
              value: ref.watch(nearbySpotsProvider),
              onRetry: () => ref.invalidate(nearbySpotsProvider),
              data: (spots) => SpotsMap(spots: spots),
            ),
          ),
          const Positioned(
            top: 8,
            left: 8,
            right: 8,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RadiusFilterBar(),
                LocationStatusBanner(),
                _EmptyAreaHint(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Indique qu'aucun spot n'est dans le rayon choisi.
class _EmptyAreaHint extends ConsumerWidget {
  const _EmptyAreaHint();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEmpty = ref.watch(
      nearbySpotsProvider.select((s) => s.value?.isEmpty ?? false),
    );
    if (!isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(context.l10n.mapNoSpotsInRadius),
      ),
    );
  }
}
