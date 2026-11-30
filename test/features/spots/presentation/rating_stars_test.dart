import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/spots/presentation/widgets/rating_stars.dart';

import '../../../helpers/pump_app.dart';

void main() {
  int count(IconData icon) => find.byIcon(icon).evaluate().length;

  testWidgets('renders full, half and empty stars', (tester) async {
    await tester.pumpApp(const RatingStars(rating: 3.5));

    expect(count(Icons.star_rounded), 3);
    expect(count(Icons.star_half_rounded), 1);
    expect(count(Icons.star_outline_rounded), 1);
  });

  testWidgets('exposes a readable label for screen readers', (tester) async {
    await tester.pumpApp(const RatingStars(rating: 4));
    expect(find.bySemanticsLabel('Rated 4.0 out of 5'), findsOneWidget);
  });
}
