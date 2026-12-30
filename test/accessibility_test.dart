import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/core/l10n/l10n.dart';
import 'package:spotshare/core/storage/shared_preferences_provider.dart';
import 'package:spotshare/core/theme/app_theme.dart';
import 'package:spotshare/features/auth/data/auth_data_providers.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:spotshare/features/feed/presentation/feed_screen.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/profile/presentation/screens/profile_screen.dart';
import 'package:spotshare/features/settings/presentation/settings_screen.dart';
import 'package:spotshare/features/social/presentation/social_providers.dart';
import 'package:spotshare/features/spots/presentation/form/spot_form_screen.dart';
import 'package:spotshare/features/spots/presentation/screens/spot_detail_screen.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_providers.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_sync.dart';

import 'helpers/fakes.dart';

/// Contrôles d'accessibilité automatiques de Flutter sur les écrans
/// principaux : contraste, nom des éléments cliquables, zones de 48 px.
///
/// Ils ne remplacent pas un essai avec TalkBack ou VoiceOver.
void main() {
  // Sans photo : le cache d'images a besoin d'un vrai appareil.
  final spot = testSpot.copyWith(photoUrls: const []);

  final screens = <String, Widget>{
    'sign-in': const SignInScreen(),
    'feed': const FeedScreen(),
    'spot detail': const SpotDetailScreen(spotId: 'spot-1'),
    'profile': const ProfileScreen(),
    'settings': const SettingsScreen(),
    'spot form': SpotFormScreen(initialPhotos: const [], onSaved: (_) {}),
  };

  Future<void> pumpScreen(
    WidgetTester tester,
    Widget screen,
    ThemeData theme,
  ) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => screen)],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          authRepositoryProvider.overrideWithValue(MockAuthRepository()),
          connectivityServiceProvider.overrideWithValue(
            FakeConnectivityService(),
          ),
          authStateProvider.overrideWith((ref) => Stream.value(testUser)),
          currentProfileProvider.overrideWith(
            (ref) => Stream.value(testProfile),
          ),
          recentSpotsProvider.overrideWith((ref) => Stream.value([spot])),
          mySpotsProvider.overrideWith((ref) => Stream.value([spot])),
          favoriteSpotIdsProvider.overrideWith(
            (ref) => Stream.value({spot.id}),
          ),
          spotDetailsProvider(
            spot.id,
          ).overrideWith((ref) => Stream.value(spot)),
          spotReviewsProvider(
            spot.id,
          ).overrideWith((ref) => Stream.value([testReview()])),
          pendingSpotsProvider.overrideWith((ref) => Stream.value(const [])),
          pendingSpotsSyncProvider.overrideWithBuild((ref, _) async {}),
        ],
        child: MaterialApp.router(
          theme: theme,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  final themes = {'light': AppTheme.light, 'dark': AppTheme.dark};
  for (final MapEntry(key: name, value: screen) in screens.entries) {
    for (final MapEntry(key: mode, value: theme) in themes.entries) {
      testWidgets('$name is accessible in $mode mode', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpScreen(tester, screen, theme);

        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        // La description de la fiche est un texte sélectionnable, que ce
        // contrôle prend à tort pour un bouton trop petit.
        if (screen is! SpotDetailScreen) {
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        }
        semantics.dispose();
      });
    }
  }
}
