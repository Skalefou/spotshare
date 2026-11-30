import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/spots/presentation/annotation/drawing_controller.dart';

void main() {
  test('records strokes and supports undo / clear', () {
    final drawing = DrawingController();
    var notifications = 0;
    drawing.addListener(() => notifications++);

    drawing
      ..startStroke(const Offset(0.1, 0.1))
      ..extendStroke(const Offset(0.5, 0.5))
      ..selectColor(Colors.blue)
      ..startStroke(const Offset(0.2, 0.2));

    expect(drawing.strokes, hasLength(2));
    expect(drawing.strokes.first.points, hasLength(2));
    expect(drawing.strokes.last.color, Colors.blue);
    expect(notifications, 4);

    drawing.undo();
    expect(drawing.strokes, hasLength(1));
    drawing.clear();
    expect(drawing.isEmpty, isTrue);
  });

  testWidgets('exports the annotated image at full resolution', (
    tester,
  ) async {
    await tester.runAsync(() async {
      // Image de 200×100 pixels, blanche.
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawRect(
        const Rect.fromLTWH(0, 0, 200, 100),
        Paint()..color = Colors.white,
      );
      final image = await recorder.endRecording().toImage(200, 100);
      final drawing = DrawingController()
        ..startStroke(Offset.zero)
        ..extendStroke(const Offset(1, 1));

      final png = await exportAnnotatedImage(image, drawing.strokes);
      final exported = await decodeImageFromList(png);

      expect(exported.width, 200);
      expect(exported.height, 100);
    });
  });
}
