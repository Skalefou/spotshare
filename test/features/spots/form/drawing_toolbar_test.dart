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
    await tester.tap(find.byTooltip('Thick brush'));
    expect(drawing.relativeWidth, DrawingController.widths['thick']);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantics.dispose();
  });

  testWidgets('brush sizes stay on one line on a phone', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final drawing = DrawingController();
    addTearDown(drawing.dispose);
    await tester.pumpApp(Scaffold(body: DrawingToolbar(drawing: drawing)));

    final sizes = find.byType(IconButton);
    expect(sizes, findsNWidgets(3));
    expect(tester.getCenter(sizes.first).dy, tester.getCenter(sizes.last).dy);
  });
}
