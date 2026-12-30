import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/spots/presentation/form/create_spot_tab.dart';
import 'package:spotshare/features/spots/presentation/form/spot_form_screen.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('offline, explains the delay and clears the form', (
    tester,
  ) async {
    await tester.pumpApp(const CreateSpotTab());
    await tester.enterText(find.byType(TextFormField).first, 'Belvédère');
    expect(find.text('Belvédère'), findsOneWidget);

    tester.widget<SpotFormScreen>(find.byType(SpotFormScreen)).onSaved((
      id: 'spot-1',
      isPending: true,
    ));
    await tester.pumpAndSettle();

    expect(
      find.text("Spot saved. It will be published once you're back online."),
      findsOneWidget,
    );
    expect(find.text('Belvédère'), findsNothing);
  });
}
