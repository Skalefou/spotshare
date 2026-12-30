import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/connectivity/connectivity_providers.dart';
import '../../../../core/error/failure_message.dart';
import '../../../../core/l10n/l10n.dart';
import '../../domain/pending_spot.dart';
import 'discard_pending_spot_dialog.dart';
import 'pending_spot_tile.dart';
import 'pending_spots_providers.dart';
import 'pending_spots_sync.dart';

/// Spots en attente de publication, affichés dans le profil.
/// Invisible quand la file est vide (le cas le plus courant).
class PendingSpotsSection extends ConsumerWidget {
  const PendingSpotsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      alignment: Alignment.topCenter,
      child: switch (ref.watch(pendingSpotsProvider)) {
        AsyncData(value: []) ||
        AsyncLoading() => const SizedBox(width: double.infinity),
        AsyncData(:final value) => _PendingSpotsCard(pendingSpots: value),
        AsyncError(:final error) => Text(failureMessage(error, context.l10n)),
      },
    );
  }
}

class _PendingSpotsCard extends ConsumerWidget {
  const _PendingSpotsCard({required this.pendingSpots});

  final List<PendingSpot> pendingSpots;

  Future<void> _discard(
    BuildContext context,
    WidgetRef ref,
    PendingSpot pending,
  ) async {
    // Lu avant l'attente : le widget peut disparaître pendant le dialogue.
    final sync = ref.read(pendingSpotsSyncProvider.notifier);
    final confirmed = await showDiscardPendingSpotDialog(
      context,
      isEdit: pending.isEdit,
    );
    if (confirmed) await sync.discard(pending.spot.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isSyncing = ref.watch(
      pendingSpotsSyncProvider.select((sync) => sync.isLoading),
    );
    final isOnline = ref.watch(
      isOnlineProvider.select((status) => status.value ?? false),
    );
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                // Flexible : passe à la ligne sur un petit écran.
                Flexible(
                  child: Text(
                    context.l10n.pendingSpotsTitle,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final pending in pendingSpots)
              PendingSpotTile(
                key: ValueKey(pending.spot.id),
                pending: pending,
                isSending:
                    isSyncing && pending.status == PendingSpotStatus.waiting,
                onRetry: isOnline
                    ? () => ref
                          .read(pendingSpotsSyncProvider.notifier)
                          .retry(pending.spot.id)
                    : null,
                onDiscard: () => _discard(context, ref, pending),
              ),
          ],
        ),
      ),
    );
  }
}
