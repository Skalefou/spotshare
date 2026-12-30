import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/presentation/widgets/rate_spot_sheet.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockSpotRepository spots;

  setUpAll(registerFallbacks);
  setUp(() {
    spots = MockSpotRepository();
    when(() => spots.submitReview(any(), any())).thenAnswer((_) async {});
  });

  Future<void> pumpSheet(WidgetTester tester, {Review? existing}) async {
    when(() => spots.watchUserReview(any(), any()))
        .thenAnswer((_) => Stream.value(existing));
    await tester.pumpApp(
      // Ouverture réelle de la feuille depuis un écran (comme dans l'app).
      Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showRateSpotSheet(context, 'spot-1'),
            child: const Text('open'),
          ),
        ),
      ),
      overrides: [
        spotRepositoryProvider.overrideWithValue(spots),
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        currentProfileProvider.overrideWith(
          (ref) => Stream.value(testProfile),
        ),
      ],
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('requires a rating', (tester) async {
    await pumpSheet(tester);

    await tester.tap(find.text('Publish'));
    await tester.pump();

    expect(find.text('Choose a rating.'), findsOneWidget);
    verifyNever(() => spots.submitReview(any(), any()));
  });

  testWidgets('announces the selected rating', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    await tester.tap(find.byTooltip('4 stars'));
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(find.byTooltip('4 stars')),
      isSemantics(isButton: true, isSelected: true),
    );
    expect(
      tester.getSemantics(find.byTooltip('3 stars')),
      isSemantics(isButton: true, isSelected: false),
    );
    semantics.dispose();
  });

  testWidgets('publishes the chosen rating with the profile name', (
    tester,
  ) async {
    await pumpSheet(tester);

    await tester.tap(find.byTooltip('4 stars'));
    await tester.enterText(find.byType(TextFormField), 'Très bon');
    await tester.tap(find.text('Publish'));
    await tester.pumpAndSettle();

    final review = verify(() => spots.submitReview('spot-1', captureAny()))
        .captured
        .single as Review;
    expect(review.rating, 4);
    expect(review.comment, 'Très bon');
    expect(review.authorName, 'Ada');
    // La feuille se ferme et confirme l'enregistrement.
    expect(find.byType(RateSpotSheet), findsNothing);
    expect(find.text('Thanks for your review!'), findsOneWidget);
  });

  testWidgets('prefills an existing review', (tester) async {
    await pumpSheet(tester, existing: testReview(rating: 2, comment: 'Bof'));

    expect(find.text('Bof'), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsNWidgets(2));
  });
}
