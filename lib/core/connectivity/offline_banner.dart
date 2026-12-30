import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import 'connectivity_providers.dart';

/// Bandeau affiché tant que l'appareil n'a pas de réseau.
///
/// Il écoute lui-même la connexion : perdre le réseau ne reconstruit que
/// ce widget, pas l'écran qui le contient.
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // État encore inconnu au démarrage → on suppose qu'il y a du réseau.
    final isOnline = ref.watch(
      isOnlineProvider.select((status) => status.value ?? true),
    );
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      child: isOnline
          ? const SizedBox(width: double.infinity)
          : const _BannerContent(),
    );
  }
}

class _BannerContent extends StatelessWidget {
  const _BannerContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foreground = theme.colorScheme.onSecondaryContainer;
    return Semantics(
      // Annoncé par le lecteur d'écran dès son apparition.
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: theme.colorScheme.secondaryContainer,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud_off_outlined, size: 18, color: foreground),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.l10n.offlineBanner,
                  style: theme.textTheme.bodySmall?.copyWith(color: foreground),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
