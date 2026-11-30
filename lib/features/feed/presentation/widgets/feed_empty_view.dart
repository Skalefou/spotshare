import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../../spots/data/spot_data_providers.dart';

/// Feed vide. En mode debug, propose de charger des spots de démo.
class FeedEmptyView extends ConsumerWidget {
  const FeedEmptyView({super.key});

  Future<void> _seed(BuildContext context, WidgetRef ref) async {
    try {
      // `listen` le temps de l'attente (Riverpod 3 met en pause les
      // providers sans écouteur, voir core/riverpod/ref_extensions.dart).
      final subscription = ref.listenManual(currentAuthorProvider, (_, _) {});
      final author = await ref.read(currentAuthorProvider.future);
      subscription.close();
      await ref
          .read(demoSpotSeederProvider)
          .seed(
            uid: author.uid,
            authorName: author.name,
            avatarUrl: author.avatarUrl,
          );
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
