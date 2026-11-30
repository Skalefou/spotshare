import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_value_widget.dart';
import '../../spots/domain/spot.dart';
import '../../spots/presentation/spot_providers.dart';
import 'widgets/feed_card.dart';
import 'widgets/feed_empty_view.dart';
import 'widgets/feed_overlay_style.dart';

/// Feed immersif : un spot par écran, défilement vertical.
class FeedScreen extends ConsumerWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: AsyncValueWidget(
        value: ref.watch(recentSpotsProvider),
        onRetry: () => ref.invalidate(recentSpotsProvider),
        data: (spots) => spots.isEmpty
            ? const SafeArea(child: FeedEmptyView())
            : FeedPager(spots: spots),
      ),
    );
  }
}

/// PageView vertical des spots.
class FeedPager extends StatefulWidget {
  const FeedPager({required this.spots, super.key});

  final List<Spot> spots;

  @override
  State<FeedPager> createState() => _FeedPagerState();
}

class _FeedPagerState extends State<FeedPager> {
  /// Précharge la photo du spot suivant : quand l'utilisateur swipe,
  /// elle est déjà décodée en mémoire → pas de flash ni de saccade.
  void _precacheNext(int index) {
    if (index + 1 >= widget.spots.length) return;
    final url = widget.spots[index + 1].coverUrl;
    if (url != null) {
      precacheImage(CachedNetworkImageProvider(url), context);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _precacheNext(0);
  }

  @override
  Widget build(BuildContext context) {
    // Barre de statut claire sur fond photo, quel que soit le thème.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: Colors.black,
        child: Stack(
          children: [
            PageView.builder(
              scrollDirection: Axis.vertical,
              itemCount: widget.spots.length,
              onPageChanged: _precacheNext,
              itemBuilder: (context, index) => _ResponsiveFeedPage(
                child: FeedCard(spot: widget.spots[index]),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  context.l10n.appTitle,
                  style: FeedOverlayStyle.apply(
                    Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sur un écran large (tablette, paysage), la carte garde un format
/// portrait centré au lieu d'étirer la photo sur toute la largeur.
class _ResponsiveFeedPage extends StatelessWidget {
  const _ResponsiveFeedPage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxCardWidth = constraints.maxHeight * 0.65;
        if (constraints.maxWidth <= maxCardWidth) return child;
        return Center(
          child: SizedBox(width: maxCardWidth, child: child),
        );
      },
    );
  }
}
