import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/presentation/screens/spot_list_screen.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';
import 'package:spotshare/features/spots/presentation/widgets/spot_card.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('shows an empty state with the debug seed button', (
    tester,
  ) async {
    await tester.pumpApp(
      const SpotListScreen(),
      overrides: [
        recentSpotsProvider.overrideWith((ref) => Stream.value(const [])),
      ],
    );
    await tester.pumpAndSettle();

    expect(find.text('No spots yet. Be the first to share one!'), findsOneWidget);
    // Les tests tournent en mode debug : le bouton de démo est visible.
    expect(find.text('Load demo spots'), findsOneWidget);
  });

  testWidgets('shows one card per spot', (tester) async {
    await tester.pumpApp(
      const SpotListScreen(),
      overrides: [
        recentSpotsProvider.overrideWith(
          (ref) => Stream.value([
            testSpot,
            testSpot.copyWith(id: 'spot-2', title: 'Belvédère'),
          ]),
        ),
      ],
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(SpotCard), findsNWidgets(2));
    expect(find.text('Belvédère'), findsOneWidget);
  });
}
