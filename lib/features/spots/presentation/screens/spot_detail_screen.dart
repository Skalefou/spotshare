import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/layout/breakpoints.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../../../social/presentation/widgets/comments_sheet.dart';
import '../../../social/presentation/widgets/favorite_button.dart';
import '../../../social/presentation/widgets/share_spot_button.dart';
import '../../domain/spot.dart';
import '../spot_providers.dart';
import '../widgets/reviews_sliver.dart';
import '../widgets/spot_gallery.dart';
import '../widgets/spot_info_section.dart';

/// Fiche détaillée d'un spot.
class SpotDetailScreen extends ConsumerWidget {
  const SpotDetailScreen({required this.spotId, super.key});

  final String spotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spot = ref.watch(spotDetailsProvider(spotId));
    // `value` reste disponible pendant un rechargement : on garde la fiche
    // affichée au lieu de la remplacer par un spinner.
    final loaded = spot.value;
    if (loaded != null) return _SpotDetailLayout(spot: loaded);

    // Chargement initial, erreur ou spot introuvable : Scaffold simple
    // avec bouton retour.
    return Scaffold(
      appBar: AppBar(leading: const _BackOrHomeButton()),
      body: AsyncValueWidget(
        value: spot,
        onRetry: () => ref.invalidate(spotDetailsProvider(spotId)),
        // Données `null` : spot supprimé ou lien invalide.
        data: (_) => Center(child: Text(context.l10n.spotNotFound)),
      ),
    );
  }
}

/// Choisit la mise en page selon la largeur disponible.
class _SpotDetailLayout extends StatelessWidget {
  const _SpotDetailLayout({required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) =>
          constraints.maxWidth >= Breakpoints.expanded
              ? _WideLayout(spot: spot)
              : _CompactLayout(spot: spot),
    );
  }
}

/// Téléphone : la galerie se replie dans l'AppBar en défilant.
///
/// Tant que la photo est dépliée, les icônes passent en blanc sur un
/// dégradé sombre (lisibles quelle que soit la photo) ; une fois repliée,
/// l'AppBar reprend les couleurs du thème et affiche le titre.
class _CompactLayout extends StatefulWidget {
  const _CompactLayout({required this.spot});

  final Spot spot;

  @override
  State<_CompactLayout> createState() => _CompactLayoutState();
}

class _CompactLayoutState extends State<_CompactLayout> {
  /// `ValueNotifier` plutôt que `setState` : seule l'AppBar se reconstruit
  /// quand la galerie se replie, pas toute la fiche.
  final _collapsed = ValueNotifier(false);

  @override
  void dispose() {
    _collapsed.dispose();
    super.dispose();
  }

  bool _onScroll(ScrollNotification notification, double collapseOffset) {
    // Seul le défilement vertical principal compte (pas la galerie).
    if (notification.depth == 0 &&
        notification.metrics.axis == Axis.vertical) {
      _collapsed.value = notification.metrics.pixels >= collapseOffset;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final spot = widget.spot;
    final galleryHeight = MediaQuery.sizeOf(context).width * 0.75;
    final topPadding = MediaQuery.paddingOf(context).top;
    final collapseOffset = galleryHeight - kToolbarHeight - topPadding;
    return Scaffold(
      body: NotificationListener<ScrollNotification>(
        onNotification: (n) => _onScroll(n, collapseOffset),
        child: CustomScrollView(
          slivers: [
            ValueListenableBuilder(
              valueListenable: _collapsed,
              builder: (context, collapsed, _) => SliverAppBar(
                pinned: true,
                expandedHeight: galleryHeight,
                // null = couleurs du thème une fois repliée.
                foregroundColor: collapsed ? null : Colors.white,
                systemOverlayStyle: collapsed
                    ? null
                    : SystemUiOverlayStyle.light, // barre d'état claire
                leading: const _BackOrHomeButton(),
                title: AnimatedOpacity(
                  opacity: collapsed ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Text(spot.title),
                ),
                actions: _actions(context, spot),
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.pin,
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      SpotGallery(spotId: spot.id, photoUrls: spot.photoUrls),
                      const _TopScrim(),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SafeArea(top: false, child: SpotInfoSection(spot: spot)),
            ),
            SliverSafeArea(top: false, sliver: ReviewsSliver(spotId: spot.id)),
          ],
        ),
      ),
    );
  }
}

/// Dégradé sombre en haut de la photo, sous la barre d'état et l'AppBar.
/// `IgnorePointer` : le tap traverse jusqu'à la galerie (plein écran).
class _TopScrim extends StatelessWidget {
  const _TopScrim();

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          height: 140,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x99000000), Color(0x00000000)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tablette / paysage : galerie à gauche, informations à droite.
class _WideLayout extends StatelessWidget {
  const _WideLayout({required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const _BackOrHomeButton(),
        title: Text(spot.title),
        actions: _actions(context, spot),
      ),
      body: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: SpotGallery(spotId: spot.id, photoUrls: spot.photoUrls),
            ),
            Expanded(
              flex: 4,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: SpotInfoSection(spot: spot)),
                  ReviewsSliver(spotId: spot.id),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Actions de l'AppBar de la fiche (communes aux deux layouts).
List<Widget> _actions(BuildContext context, Spot spot) => [
      _EditSpotButton(spot: spot),
      FavoriteButton(spotId: spot.id),
      IconButton(
        tooltip: context.l10n.commentsAction,
        icon: const Icon(Icons.mode_comment_outlined),
        onPressed: () => showCommentsSheet(context, spot.id),
      ),
      ShareSpotButton(spot: spot),
    ];

/// Retour arrière classique, ou « accueil » quand la fiche a été ouverte
/// par un deep link : elle est alors seule dans la pile de navigation et
/// il n'y a rien derrière elle.
class _BackOrHomeButton extends StatelessWidget {
  const _BackOrHomeButton();

  @override
  Widget build(BuildContext context) {
    if (context.canPop()) return const BackButton();
    return IconButton(
      tooltip: context.l10n.backToFeed,
      icon: const Icon(Icons.home_outlined),
      onPressed: () => context.go(AppRoutes.feed),
    );
  }
}

/// Bouton « Modifier », visible uniquement par l'auteur du spot.
/// (Les règles Firestore refusent de toute façon l'édition aux autres.)
class _EditSpotButton extends ConsumerWidget {
  const _EditSpotButton({required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isAuthor = ref.watch(
      authStateProvider.select((s) => s.value?.uid == spot.authorId),
    );
    if (!isAuthor) return const SizedBox.shrink();
    return IconButton(
      tooltip: context.l10n.editAction,
      icon: const Icon(Icons.edit_outlined),
      onPressed: () => context.push(AppRoutes.editSpot(spot.id)),
    );
  }
}
