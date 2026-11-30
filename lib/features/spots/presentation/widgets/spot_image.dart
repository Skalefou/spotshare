import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

/// Photo distante mise en cache (disque + mémoire).
///
/// L'image est décodée à la largeur réellement affichée (`memCacheWidth`) :
/// une photo 4000 px affichée sur 400 dp n'occupe pas 60 Mo de RAM,
/// ce qui évite les saccades pendant le défilement.
class SpotImage extends StatelessWidget {
  const SpotImage({
    required this.url,
    this.fit = BoxFit.cover,
    super.key,
  });

  final String? url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final imageUrl = url;
    if (imageUrl == null || imageUrl.isEmpty) return const _ImagePlaceholder();
    return LayoutBuilder(
      builder: (context, constraints) {
        final dpr = MediaQuery.devicePixelRatioOf(context);
        final width = constraints.maxWidth;
        return CachedNetworkImage(
          imageUrl: imageUrl,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          memCacheWidth: width.isFinite ? (width * dpr).round() : null,
          fadeInDuration: const Duration(milliseconds: 200),
          placeholder: (_, _) => const _ImagePlaceholder(),
          errorWidget: (_, _, _) =>
              const _ImagePlaceholder(icon: Icons.broken_image_outlined),
        );
      },
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({this.icon = Icons.image_outlined});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(child: Icon(icon, color: colors.onSurfaceVariant)),
    );
  }
}
