import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/profile/presentation/screens/profile_screen.dart';
import 'package:spotshare/features/social/presentation/social_providers.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_providers.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_sync.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  Future<void> pumpProfile(
    WidgetTester tester,
    UserProfile? profile, {
    Size size = const Size(400, 800),
    List<PendingSpot> pendingSpots = const [],
    List<Spot> mySpots = const [],
    List<Spot> favorites = const [],
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      const ProfileScreen(),
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        mySpotsProvider.overrideWith((ref) => Stream.value(mySpots)),
        favoriteSpotsProvider.overrideWithValue(AsyncData(favorites)),
        currentProfileProvider.overrideWith((ref) => Stream.value(profile)),
        pendingSpotsProvider.overrideWith((ref) => Stream.value(pendingSpots)),
        pendingSpotsSyncProvider.overrideWithBuild((ref, _) async {}),
        connectivityServiceProvider.overrideWithValue(
          FakeConnectivityService(online: false),
        ),
      ],
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the profile and the dashboard sections', (tester) async {
    await pumpProfile(
      tester,
      testProfile.copyWith(favoriteCategories: [SpotCategory.cafe]),
    );

    expect(find.text('Ada'), findsOneWidget);
    expect(find.text('Coffee lover'), findsOneWidget);
    expect(find.text('Specialty coffee'), findsOneWidget);
    expect(find.text('My spots'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
  });

  testWidgets('shows the spots waiting to be published', (tester) async {
    await pumpProfile(
      tester,
      testProfile,
      pendingSpots: [PendingSpot(spot: testSpot, photos: const [])],
    );

    expect(find.text('Waiting to be published'), findsOneWidget);
    expect(find.text(testSpot.title), findsOneWidget);
  });

  testWidgets('lists my spots and my favorites', (tester) async {
    await pumpProfile(
      tester,
      testProfile,
      mySpots: [testSpot],
      favorites: [testSpot.copyWith(id: 'spot-2', title: 'Belvédère')],
    );

    expect(find.text(testSpot.title), findsOneWidget);
    expect(find.text('Belvédère'), findsOneWidget);
    expect(find.text("You haven't shared any spot yet."), findsNothing);
    expect(find.text('No favorites yet.'), findsNothing);
  });

  testWidgets('explains empty sections', (tester) async {
    await pumpProfile(tester, testProfile);

    expect(find.text("You haven't shared any spot yet."), findsOneWidget);
    expect(find.text('No favorites yet.'), findsOneWidget);
  });

  testWidgets('one of my spots can also be a favorite', (tester) async {
    await pumpProfile(
      tester,
      testProfile,
      mySpots: [testSpot],
      favorites: [testSpot],
    );
    expect(find.text(testSpot.title), findsNWidgets(2));

    // Une transition avec deux tags Hero identiques lèverait une erreur.
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .push(MaterialPageRoute<void>(builder: (_) => const SizedBox()))
        .ignore();
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows a placeholder when the bio is empty', (tester) async {
    await pumpProfile(tester, testProfile.copyWith(bio: ''));
    expect(find.text('No bio yet.'), findsOneWidget);
  });

  testWidgets('offers to recreate a missing profile', (tester) async {
    await pumpProfile(tester, null);
    expect(find.text('Your profile could not be loaded.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('uses a two-column layout on large screens', (tester) async {
    await pumpProfile(tester, testProfile, size: const Size(1200, 800));
    // En-tête et sections côte à côte : même ordonnée de départ.
    final nameTop = tester.getTopLeft(find.text('Ada')).dy;
    final sectionTop = tester.getTopLeft(find.text('My spots')).dy;
    expect(sectionTop, lessThan(nameTop + 100));
    expect(tester.getTopLeft(find.text('My spots')).dx, greaterThan(360));
  });
}
