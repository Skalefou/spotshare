import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../spot_hero_tags.dart';
import 'page_indicator.dart';
import 'spot_image.dart';

/// Carrousel des photos d'un spot : swipe horizontal, indicateur de page,
/// et ouverture en plein écran au tap.
class SpotGallery extends StatefulWidget {
  const SpotGallery({required this.spotId, required this.photoUrls, super.key});

  final String spotId;
  final List<String> photoUrls;

  @override
  State<SpotGallery> createState() => _SpotGalleryState();
}

class _SpotGalleryState extends State<SpotGallery> {
  // ValueNotifier plutôt que setState : changer de photo ne reconstruit
  // que l'indicateur de page (voir PageIndicator).
  final _page = ValueNotifier<int>(0);

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photos = widget.photoUrls;
    if (photos.isEmpty) {
      return Hero(
        tag: SpotHeroTags.photo(widget.spotId, 0),
        child: const SpotImage(url: null),
      );
    }
    final l10n = context.l10n;
    return Stack(
      fit: StackFit.expand,
      children: [
        PageView.builder(
          itemCount: photos.length,
          onPageChanged: (index) => _page.value = index,
          itemBuilder: (context, index) => Semantics(
            button: true,
            label: l10n.photoSemantics(index + 1, photos.length),
            child: GestureDetector(
              onTap: () => context.push(
                AppRoutes.spotPhotos(widget.spotId, index: index),
              ),
              child: Hero(
                tag: SpotHeroTags.photo(widget.spotId, index),
                child: SpotImage(url: photos[index]),
              ),
            ),
          ),
        ),
        if (photos.length > 1)
          Positioned(
            left: 0,
            right: 0,
            bottom: 16,
            child: Center(
              child: PageIndicator(count: photos.length, page: _page),
            ),
          ),
      ],
    );
  }
}
