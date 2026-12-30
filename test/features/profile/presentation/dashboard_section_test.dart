import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/profile/presentation/widgets/dashboard_section.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('a long title wraps when the text is enlarged', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpApp(
      const Scaffold(
        body: DashboardSection(
          title: 'Favorites',
          icon: Icons.favorite_outline,
          child: SizedBox.shrink(),
        ),
      ),
    );

    // Un débordement lèverait une erreur.
    expect(tester.takeException(), isNull);
  });
}
