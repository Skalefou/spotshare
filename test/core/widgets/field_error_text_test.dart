import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/widgets/field_error_text.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('is announced as soon as it appears', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(const FieldErrorText('Required'));

    expect(
      tester.getSemantics(find.text('Required')),
      isSemantics(label: 'Required', isLiveRegion: true),
    );
    semantics.dispose();
  });
}
