import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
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
class _CompactLayout extends StatelessWidget {
  const _CompactLayout({required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context) {
    final galleryHeight = MediaQuery.sizeOf(context).width * 0.75;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: const _BackOrHomeButton(),
            expandedHeight: galleryHeight,
            title: Text(spot.title),
            actions: _actions(context, spot),
            flexibleSpace: FlexibleSpaceBar(
              // Le titre n'apparaît qu'une fois la galerie repliée.
              collapseMode: CollapseMode.pin,
              background: SpotGallery(
                spotId: spot.id,
                photoUrls: spot.photoUrls,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SafeArea(top: false, child: SpotInfoSection(spot: spot)),
          ),
          SliverSafeArea(top: false, sliver: ReviewsSliver(spotId: spot.id)),
        ],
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
