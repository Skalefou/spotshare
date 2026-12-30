import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/feed/presentation/feed_screen.dart';
import 'package:spotshare/features/feed/presentation/widgets/feed_card.dart';
import 'package:spotshare/features/social/presentation/social_providers.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_app.dart';

void main() {
  Future<void> pumpFeed(WidgetTester tester, List<Spot> spots) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      const FeedScreen(),
      overrides: [
        recentSpotsProvider.overrideWith((ref) => Stream.value(spots)),
        favoriteSpotIdsProvider.overrideWith((ref) => Stream.value(const {})),
      ],
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets('shows one full-screen card with its counters', (tester) async {
    await pumpFeed(tester, [
      testSpot.copyWith(favoriteCount: 12, commentCount: 3),
    ]);

    expect(find.byType(FeedCard), findsOneWidget);
    expect(find.text('Café des Volcans'), findsOneWidget);
    expect(find.text('12'), findsOneWidget); // favoris
    expect(find.text('3'), findsOneWidget); // commentaires
    expect(find.text('4.5'), findsOneWidget); // note moyenne
    // La carte occupe tout l'écran.
    expect(tester.getSize(find.byType(FeedCard)), const Size(400, 800));
  });

  testWidgets('counters are read with their meaning', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpFeed(tester, [
      testSpot.copyWith(favoriteCount: 12, commentCount: 0),
    ]);
    // Pendant le fondu d'entrée, le contenu n'est pas encore annoncé.
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.bySemanticsLabel('12 favorites'), findsOneWidget);
    expect(find.bySemanticsLabel('No comments'), findsOneWidget);
    expect(find.bySemanticsLabel('Rated 4.5 out of 5'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('swiping up shows the next spot', (tester) async {
    await pumpFeed(tester, [
      testSpot,
      testSpot.copyWith(id: 'spot-2', title: 'Belvédère de Belleville'),
    ]);

    await tester.fling(find.byType(PageView), const Offset(0, -500), 1000);
    await tester.pumpAndSettle();

    expect(find.text('Belvédère de Belleville'), findsOneWidget);
  });

  testWidgets('offers demo data when the feed is empty', (tester) async {
    await pumpFeed(tester, const []);
    expect(find.text('Load demo spots'), findsOneWidget);
  });

  testWidgets('keeps a portrait card on wide screens', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    await pumpFeed(tester, [testSpot]);
    tester.view.physicalSize = const Size(1200, 800);
    await tester.pump();
    expect(tester.getSize(find.byType(FeedCard)).width, lessThan(600));
  });
}
