import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/l10n/l10n.dart';
import 'package:spotshare/core/theme/app_theme.dart';
import 'package:spotshare/features/social/presentation/social_providers.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/presentation/screens/photo_viewer_screen.dart';
import 'package:spotshare/features/spots/presentation/screens/spot_detail_screen.dart';
import 'package:spotshare/features/spots/presentation/screens/spot_photos_route.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';
import 'package:spotshare/features/spots/presentation/widgets/page_indicator.dart';

import '../../../helpers/fakes.dart';

void main() {
  /// Monte la fiche dans un vrai GoRouter (le tap sur une photo navigue).
  Future<void> pumpDetail(
    WidgetTester tester, {
    Spot? spot,
    List<Review> reviews = const [],
    Size size = const Size(400, 900),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/spot/spot-1',
      routes: [
        GoRoute(
          path: '/spot/:spotId',
          builder: (_, state) =>
              SpotDetailScreen(spotId: state.pathParameters['spotId']!),
          routes: [
            GoRoute(
              path: 'photos',
              builder: (_, state) => SpotPhotosRoute(
                spotId: state.pathParameters['spotId']!,
                initialIndex:
                    int.parse(state.uri.queryParameters['index'] ?? '0'),
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          spotDetailsProvider.overrideWith((ref, id) => Stream.value(spot)),
          favoriteSpotIdsProvider.overrideWith(
            (ref) => Stream.value(const {}),
          ),
          spotReviewsProvider.overrideWith(
            (ref, id) => Stream.value(reviews),
          ),
        ],
        child: MaterialApp.router(
          theme: AppTheme.light,
          routerConfig: router,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  /// La fiche contient plusieurs zones défilantes (galerie, texte…) :
  /// on fait défiler la liste principale, la première dans l'arbre.
  Future<void> scrollTo(WidgetTester tester, Finder finder) =>
      tester.scrollUntilVisible(
        finder,
        200,
        scrollable: find
            .descendant(
              of: find.byType(CustomScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );

  testWidgets('shows the spot details', (tester) async {
    await pumpDetail(tester, spot: testSpot);

    expect(find.text('Café des Volcans'), findsWidgets);
    expect(find.text('Specialty coffee'), findsOneWidget);
    expect(find.text('12 rue des Martyrs, Paris'), findsOneWidget);
    expect(find.text('Torréfaction maison.'), findsOneWidget);
    expect(find.text('#wifi'), findsOneWidget);
    expect(find.text('Shared by Ada'), findsOneWidget);
    // Note moyenne : 9 / 2 = 4.5.
    expect(find.text('4.5'), findsOneWidget);
    expect(find.text('2 reviews'), findsOneWidget);
    // 2 photos → indicateur de page visible.
    expect(find.byType(PageIndicator), findsOneWidget);
  });

  testWidgets('lists community reviews', (tester) async {
    await pumpDetail(
      tester,
      spot: testSpot,
      reviews: [testReview(comment: 'Meilleur filtre du quartier')],
    );
    await scrollTo(tester, find.text('Meilleur filtre du quartier'));

    expect(find.text('Community reviews'), findsOneWidget);
    expect(find.text('Grace'), findsOneWidget);
  });

  testWidgets('shows an empty state without reviews', (tester) async {
    await pumpDetail(tester, spot: testSpot);
    await scrollTo(tester, find.text('No reviews yet.'));
    expect(find.text('No reviews yet.'), findsOneWidget);
  });

  testWidgets('offers a way home when opened from a deep link',
      (tester) async {
    // La fiche est la première page de la pile (comme après un deep link) :
    // pas de flèche retour, mais un bouton vers le feed.
    await pumpDetail(tester, spot: testSpot);

    expect(find.byType(BackButton), findsNothing);
    expect(find.byTooltip('Back to feed'), findsOneWidget);
    expect(find.byTooltip('Share'), findsOneWidget);
  });

  testWidgets('app bar is readable over the photo, themed once collapsed',
      (tester) async {
    // Écran bas : assez de contenu pour replier entièrement la galerie.
    await pumpDetail(tester, spot: testSpot, size: const Size(400, 500));
    SliverAppBar appBar() =>
        tester.widget<SliverAppBar>(find.byType(SliverAppBar));
    double titleOpacity() => tester
        .widget<AnimatedOpacity>(
          find.ancestor(
            of: find.text('Café des Volcans').first,
            matching: find.byType(AnimatedOpacity),
          ),
        )
        .opacity;

    // Galerie dépliée : icônes blanches, titre masqué.
    expect(appBar().foregroundColor, Colors.white);
    expect(titleOpacity(), 0);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
    await tester.pumpAndSettle();

    expect(appBar().foregroundColor, isNull);
    expect(titleOpacity(), 1);
  });

  testWidgets('shows a message when the spot does not exist', (tester) async {
    await pumpDetail(tester);
    expect(find.text('This spot no longer exists.'), findsOneWidget);
  });

  testWidgets('uses a side-by-side layout on tablets', (tester) async {
    await pumpDetail(tester, spot: testSpot, size: const Size(1200, 800));

    expect(find.byType(SliverAppBar), findsNothing);
    final galleryRight = tester.getTopRight(find.byType(PageView)).dx;
    final titleLeft =
        tester.getTopLeft(find.text('Torréfaction maison.')).dx;
    expect(titleLeft, greaterThanOrEqualTo(galleryRight));
  });

  testWidgets('tapping a photo opens the fullscreen viewer', (tester) async {
    await pumpDetail(tester, spot: testSpot);

    await tester.tap(find.byType(PageView));
    await tester.pumpAndSettle();

    expect(find.byType(PhotoViewerScreen), findsOneWidget);
    expect(find.text('1 / 2'), findsOneWidget);
  });
}
