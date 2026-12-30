import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/core/l10n/l10n.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/presentation/form/edit_spot_route.dart';

import '../../../helpers/fakes.dart';

void main() {
  setUpAll(registerFallbacks);

  testWidgets('an offline edit is queued, then resumed when reopened', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final spots = MockSpotRepository();
    when(() => spots.watchSpot(testSpot.id))
        .thenAnswer((_) => Stream.value(testSpot));
    final pending = FakePendingSpotRepository();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: TextButton(
              onPressed: () => context.push('/edit'),
              child: const Text('Open'),
            ),
          ),
        ),
        GoRoute(
          path: '/edit',
          builder: (_, _) => EditSpotRoute(spotId: testSpot.id),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          spotRepositoryProvider.overrideWithValue(spots),
          photoStorageRepositoryProvider.overrideWithValue(
            MockPhotoStorageRepository(),
          ),
          pendingSpotRepositoryProvider.overrideWithValue(pending),
          connectivityServiceProvider.overrideWithValue(
            FakeConnectivityService(online: false),
          ),
          authStateProvider.overrideWith((ref) => Stream.value(testUser)),
          currentProfileProvider.overrideWith(
            (ref) => Stream.value(testProfile),
          ),
        ],
        child: MaterialApp.router(
          locale: const Locale('en'),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'New title');
    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Changes saved.'), findsOneWidget);
    expect(pending.all.single.spot.title, 'New title');
    verifyNever(() => spots.updateSpot(any()));

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextFormField, 'New title'), findsOneWidget);
  });
}
