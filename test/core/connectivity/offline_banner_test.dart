import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/core/connectivity/offline_banner.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('appears offline and disappears once back online', (
    tester,
  ) async {
    final status = StreamController<bool>();
    addTearDown(status.close);
    await tester.pumpApp(
      const Scaffold(body: OfflineBanner()),
      overrides: [isOnlineProvider.overrideWith((ref) => status.stream)],
    );
    final banner = find.textContaining("You're offline");
    expect(banner, findsNothing);

    status.add(false);
    await tester.pumpAndSettle();
    expect(banner, findsOneWidget);

    status.add(true);
    await tester.pumpAndSettle();
    expect(banner, findsNothing);
  });

  testWidgets('is translated in French', (tester) async {
    await tester.pumpApp(
      const Scaffold(body: OfflineBanner()),
      locale: const Locale('fr'),
      overrides: [isOnlineProvider.overrideWith((ref) => Stream.value(false))],
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Hors ligne'), findsOneWidget);
  });
}
