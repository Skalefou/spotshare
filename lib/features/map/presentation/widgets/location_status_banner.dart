import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/failure_message.dart';
import '../../../../core/l10n/l10n.dart';
import '../map_providers.dart';

/// Explique pourquoi la position est indisponible et propose d'y remédier.
/// Invisible quand la localisation fonctionne.
class LocationStatusBanner extends ConsumerWidget {
  const LocationStatusBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final position = ref.watch(currentPositionProvider);
    final l10n = context.l10n;
    final error = position.error;
    if (error == null) return const SizedBox.shrink();

    // Permission bloquée ou GPS coupé : seul un réglage système peut aider.
    final needsSettings =
        error is LocationFailure &&
        error.reason != LocationFailureReason.permissionDenied;
    return Card(
      color: Theme.of(context).colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Row(
          children: [
            const Icon(Icons.location_off_outlined),
            const SizedBox(width: 12),
            Expanded(child: Text(failureMessage(error, l10n))),
            TextButton(
              onPressed: () async {
                if (needsSettings) {
                  await ref
                      .read(locationRepositoryProvider)
                      .openSettings(
                        locationServices:
                            error.reason ==
                            LocationFailureReason.serviceDisabled,
                      );
                }
                ref.invalidate(currentPositionProvider);
              },
              child: Text(needsSettings ? l10n.openSettings : l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
