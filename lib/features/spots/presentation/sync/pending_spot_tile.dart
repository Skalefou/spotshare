import 'dart:io';

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../domain/pending_spot.dart';
import '../widgets/spot_image.dart';

/// Ligne d'un spot en attente : photo locale, état et actions.
class PendingSpotTile extends StatelessWidget {
  const PendingSpotTile({
    required this.pending,
    required this.isSending,
    required this.onRetry,
    required this.onDiscard,
    super.key,
  });

  final PendingSpot pending;

  /// Une synchronisation est en cours : les actions sont masquées.
  final bool isSending;

  /// `null` quand un nouvel essai est inutile (pas de réseau).
  final VoidCallback? onRetry;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final hasFailed = pending.status == PendingSpotStatus.failed;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: _Thumbnail(photo: pending.photos.firstOrNull),
      title: Text(
        pending.spot.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Align(
          // La clé change avec l'état → fondu entre les deux textes.
          key: ValueKey((hasFailed, isSending)),
          alignment: AlignmentDirectional.centerStart,
          child: Text(switch (pending.status) {
            PendingSpotStatus.failed => l10n.pendingSpotFailed,
            PendingSpotStatus.waiting when isSending => l10n.pendingSpotSending,
            PendingSpotStatus.waiting when pending.isEdit =>
              l10n.pendingEditWaiting,
            PendingSpotStatus.waiting => l10n.pendingSpotWaiting,
          }, style: hasFailed ? TextStyle(color: colors.error) : null),
        ),
      ),
      trailing: isSending
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onRetry != null)
                  IconButton(
                    tooltip: l10n.pendingSpotRetry,
                    icon: const Icon(Icons.refresh),
                    onPressed: onRetry,
                  ),
                IconButton(
                  tooltip: pending.isEdit
                      ? l10n.pendingEditDiscard
                      : l10n.pendingSpotDiscard,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDiscard,
                ),
              ],
            ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.photo});

  static const double _size = 48;

  final PendingPhoto? photo;

  @override
  Widget build(BuildContext context) {
    const placeholder = Icon(Icons.image_outlined);
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox.square(
        dimension: _size,
        child: switch (photo) {
          PendingPhoto(filePath: final path?) => Image.file(
            File(path),
            fit: BoxFit.cover,
            // Décodée à la taille affichée, pas en 1600 px.
            cacheWidth: (_size * MediaQuery.devicePixelRatioOf(context))
                .round(),
            errorBuilder: (_, _, _) => placeholder,
          ),
          // Photo déjà en ligne d'un spot modifié.
          PendingPhoto(uploadedUrl: final url?) => SpotImage(url: url),
          _ => placeholder,
        },
      ),
    );
  }
}
