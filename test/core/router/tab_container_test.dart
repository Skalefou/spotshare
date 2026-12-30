import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/router/tab_container.dart';

void main() {
  // Le même spot peut être affiché dans le feed et dans le profil.
  testWidgets('a tag used in two tabs does not break transitions', (
    tester,
  ) async {
    const photo = Hero(tag: 'spot-1', child: SizedBox.square(dimension: 50));
    await tester.pumpWidget(
      const MaterialApp(
        home: TabContainer(currentIndex: 1, children: [photo, photo]),
      ),
    );

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute<void>(builder: (_) => photo)).ignore();
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
