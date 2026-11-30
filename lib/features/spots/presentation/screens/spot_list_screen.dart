import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/spot.dart';
import '../spot_providers.dart';
import '../widgets/spot_card.dart';

/// Liste des spots récents (provisoire : remplacée par le feed immersif
/// de l'axe 2).
class SpotListScreen extends ConsumerWidget {
  const SpotListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navFeed)),
      body: SafeArea(
        child: AsyncValueWidget(
          value: ref.watch(recentSpotsProvider),
          onRetry: () => ref.invalidate(recentSpotsProvider),
          data: (spots) =>
              spots.isEmpty ? const _EmptyFeed() : _SpotGrid(spots: spots),
        ),
      ),
    );
  }
}

/// Grille adaptative : 1 colonne sur téléphone, 2 ou 3 sur tablette.
class _SpotGrid extends StatelessWidget {
  const _SpotGrid({required this.spots});

  final List<Spot> spots;

  @override
  Widget build(BuildContext context) {
    // `builder` : seules les cartes visibles sont construites.
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 520,
        mainAxisExtent: 300,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: spots.length,
      itemBuilder: (context, index) => SpotCard(spot: spots[index]),
    );
  }
}

class _EmptyFeed extends ConsumerWidget {
  const _EmptyFeed();

  Future<void> _seed(BuildContext context, WidgetRef ref) async {
    final user = ref.read(authStateProvider).value;
    if (user == null) return;
    final name = ref.read(currentProfileProvider).value?.displayName ??
        user.displayName ??
        user.email;
    try {
      await ref.read(demoSpotSeederProvider).seed(user, name);
    } on Object catch (error) {
      if (context.mounted) showErrorSnackBar(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.explore_outlined, size: 64),
            const SizedBox(height: 12),
            Text(l10n.feedEmpty, textAlign: TextAlign.center),
            // Outil de développement : absent des builds release.
            if (kDebugMode) ...[
              const SizedBox(height: 16),
              FilledButton.tonalIcon(
                onPressed: () => _seed(context, ref),
                icon: const Icon(Icons.auto_awesome),
                label: Text(l10n.seedDemoSpots),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
