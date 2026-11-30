import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../spot_providers.dart';
import 'photo_viewer_screen.dart';

/// Point d'entrée de la route `/spot/:id/photos` : récupère les photos du
/// spot (déjà en cache si on vient de la fiche) puis ouvre la visionneuse.
class SpotPhotosRoute extends ConsumerWidget {
  const SpotPhotosRoute({
    required this.spotId,
    required this.initialIndex,
    super.key,
  });

  final String spotId;
  final int initialIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photos = ref.watch(
      spotDetailsProvider(spotId).select((s) => s.value?.photoUrls),
    );
    if (photos == null || photos.isEmpty) {
      return const ColoredBox(
        color: Colors.black,
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return PhotoViewerScreen(
      spotId: spotId,
      photoUrls: photos,
      initialIndex: initialIndex.clamp(0, photos.length - 1),
    );
  }
}
