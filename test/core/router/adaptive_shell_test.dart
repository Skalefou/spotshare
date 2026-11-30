import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotshare/app.dart';
import 'package:spotshare/core/storage/shared_preferences_provider.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../helpers/fakes.dart';

void main() {
  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    SharedPreferences.setMockInitialValues({'settings.language': 'en'});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          // Utilisateur déjà connecté : le router affiche directement le feed.
          authStateProvider.overrideWith((ref) => Stream.value(testUser)),
          recentSpotsProvider.overrideWith((ref) => Stream.value(const [])),
        ],
        child: const SpotShareApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('phone layout uses a bottom NavigationBar', (tester) async {
    await pumpAtSize(tester, const Size(400, 800));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets('tablet layout uses a NavigationRail', (tester) async {
    await pumpAtSize(tester, const Size(1000, 800));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('tapping a destination switches tab', (tester) async {
    await pumpAtSize(tester, const Size(400, 800));
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(AppBar, 'Map'), findsOneWidget);
  });
}
