import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/error/failure_message.dart';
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
          // La carte reste affichée même si les spots ne chargent pas
          // (erreur ou chargement indiqués par-dessus, voir _SpotsStatus).
          Consumer(
            builder: (context, ref, _) => SpotsMap(
              spots: ref.watch(nearbySpotsProvider).value ?? const [],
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
                _SpotsStatus(),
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

/// État du chargement des spots : barre de progression, ou erreur avec
/// bouton « Réessayer ». Rien quand les spots sont chargés.
class _SpotsStatus extends ConsumerWidget {
  const _SpotsStatus();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spots = ref.watch(nearbySpotsProvider);
    if (spots.isLoading && !spots.hasValue) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 4),
        child: LinearProgressIndicator(),
      );
    }
    final error = spots.error;
    if (error == null) return const SizedBox.shrink();
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Row(
          children: [
            const Icon(Icons.cloud_off_outlined),
            const SizedBox(width: 12),
            Expanded(child: Text(failureMessage(error, context.l10n))),
            TextButton(
              onPressed: () => ref.invalidate(nearbySpotsProvider),
              child: Text(context.l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
