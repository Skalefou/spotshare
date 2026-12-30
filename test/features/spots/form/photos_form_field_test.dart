import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/presentation/form/spot_form_screen.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('photo buttons are large enough to tap', (tester) async {
    await tester.pumpApp(
      SpotFormScreen(initialPhotos: [LocalPhoto(tinyPng)], onSaved: (_) {}),
    );
    await tester.pump();

    for (final name in ['Remove photo', 'Draw on photo']) {
      final button = find.ancestor(
        of: find.byTooltip(name),
        matching: find.byType(IconButton),
      );
      expect(tester.getSize(button), const Size(48, 48), reason: name);
    }
  });
}
