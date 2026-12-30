import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/widgets/section_title.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('is announced as a header', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(const SectionTitle('Reviews'));

    expect(
      tester.getSemantics(find.text('Reviews')),
      isSemantics(label: 'Reviews', isHeader: true),
    );
    semantics.dispose();
  });
}
