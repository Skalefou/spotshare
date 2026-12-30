import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/spots/presentation/annotation/drawing_controller.dart';
import 'package:spotshare/features/spots/presentation/annotation/drawing_toolbar.dart';

import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('colors have a name and a large enough target', (tester) async {
    final semantics = tester.ensureSemantics();
    final drawing = DrawingController();
    addTearDown(drawing.dispose);
    await tester.pumpApp(Scaffold(body: DrawingToolbar(drawing: drawing)));

    await tester.tap(find.byTooltip('Blue'));
    expect(drawing.color, Colors.blue);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantics.dispose();
  });
}
