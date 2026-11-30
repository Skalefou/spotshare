import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../spot_hero_tags.dart';
import '../widgets/spot_image.dart';

/// Galerie plein écran : swipe entre les photos, zoom au pincement.
class PhotoViewerScreen extends StatefulWidget {
  const PhotoViewerScreen({
    required this.spotId,
    required this.photoUrls,
    this.initialIndex = 0,
    super.key,
  });

  final String spotId;
  final List<String> photoUrls;
  final int initialIndex;

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  late final _controller = PageController(initialPage: widget.initialIndex);
  late final _page = ValueNotifier<int>(widget.initialIndex);

  /// Quand une photo est zoomée, le glissement horizontal sert à se
  /// déplacer dans la photo : on bloque alors le swipe entre photos.
  final _zoomed = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _controller.dispose();
    _page.dispose();
    _zoomed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.photoUrls.length;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        leading: CloseButton(onPressed: () => Navigator.of(context).maybePop()),
        title: ValueListenableBuilder<int>(
          valueListenable: _page,
          builder: (context, page, _) =>
              Text(context.l10n.photoCounter(page + 1, total)),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: ValueListenableBuilder<bool>(
        valueListenable: _zoomed,
        builder: (context, zoomed, _) => PageView.builder(
          controller: _controller,
          physics: zoomed
              ? const NeverScrollableScrollPhysics()
              : const PageScrollPhysics(),
          itemCount: total,
          onPageChanged: (index) => _page.value = index,
          itemBuilder: (context, index) => _ZoomablePhoto(
            heroTag: SpotHeroTags.photo(widget.spotId, index),
            url: widget.photoUrls[index],
            onZoomChanged: (isZoomed) => _zoomed.value = isZoomed,
          ),
        ),
      ),
    );
  }
}

class _ZoomablePhoto extends StatefulWidget {
  const _ZoomablePhoto({
    required this.heroTag,
    required this.url,
    required this.onZoomChanged,
  });

  final String heroTag;
  final String url;
  final ValueChanged<bool> onZoomChanged;

  @override
  State<_ZoomablePhoto> createState() => _ZoomablePhotoState();
}

class _ZoomablePhotoState extends State<_ZoomablePhoto> {
  final _transform = TransformationController();

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      transformationController: _transform,
      maxScale: 4,
      onInteractionEnd: (_) => widget.onZoomChanged(
        _transform.value.getMaxScaleOnAxis() > 1.01,
      ),
      child: Center(
        child: Hero(
          tag: widget.heroTag,
          child: SpotImage(url: widget.url, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
