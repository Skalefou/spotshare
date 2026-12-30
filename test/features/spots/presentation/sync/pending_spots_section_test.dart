import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_section.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/pump_app.dart';

void main() {
  late FakePendingSpotRepository pending;
  late FakeConnectivityService connectivity;
  late MockSpotRepository spots;

  setUpAll(registerFallbacks);

  setUp(() {
    pending = FakePendingSpotRepository();
    connectivity = FakeConnectivityService(online: false);
    spots = MockSpotRepository();
    when(() => spots.createSpot(any())).thenAnswer((_) async {});
  });

  Future<void> pumpSection(WidgetTester tester) async {
    await tester.pumpApp(
      const Scaffold(body: PendingSpotsSection()),
      overrides: [
        pendingSpotRepositoryProvider.overrideWithValue(pending),
        spotRepositoryProvider.overrideWithValue(spots),
        photoStorageRepositoryProvider.overrideWithValue(
          MockPhotoStorageRepository(),
        ),
        connectivityServiceProvider.overrideWithValue(connectivity),
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
      ],
    );
    await tester.pumpAndSettle();
  }

  testWidgets('is hidden when nothing is waiting', (tester) async {
    await pumpSection(tester);

    expect(find.text('Waiting to be published'), findsNothing);
  });

  testWidgets('lists the waiting spots while offline', (tester) async {
    await pending.add(testSpot, const []);
    await pumpSection(tester);

    expect(find.text(testSpot.title), findsOneWidget);
    expect(find.text("Will be sent once you're online"), findsOneWidget);
    expect(find.byTooltip('Send again'), findsNothing); // inutile sans réseau
  });

  testWidgets('shows progress, then disappears once published', (tester) async {
    final publication = Completer<void>();
    when(() => spots.createSpot(any())).thenAnswer((_) => publication.future);
    await pending.add(testSpot, const []);
    await pumpSection(tester);

    connectivity.online = true;
    // Pas de pumpAndSettle : l'indicateur de progression tourne en continu.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Sending…'), findsOneWidget);

    publication.complete();
    await tester.pumpAndSettle();
    expect(find.text(testSpot.title), findsNothing);
  });

  testWidgets('a rejected spot can be sent again', (tester) async {
    connectivity.online = true;
    await pending.add(testSpot, const []);
    await pending.setStatus(testSpot.id, PendingSpotStatus.failed);
    await pumpSection(tester);
    expect(find.text('Rejected by the server'), findsOneWidget);

    await tester.tap(find.byTooltip('Send again'));
    await tester.pumpAndSettle();

    verify(() => spots.createSpot(any())).called(1);
    expect(pending.all, isEmpty);
  });

  testWidgets('a pending edit has its own wording', (tester) async {
    await pending.add(testSpot, const [], isEdit: true);
    await pumpSection(tester);

    expect(
      find.text("Changes will be sent once you're online"),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Discard changes'));
    await tester.pumpAndSettle();
    expect(find.text('Discard these changes?'), findsOneWidget);
  });

  testWidgets('deleting asks for confirmation first', (tester) async {
    await pending.add(testSpot, const []);
    await pumpSection(tester);

    await tester.tap(find.byTooltip('Delete from device'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(pending.all, hasLength(1));

    await tester.tap(find.byTooltip('Delete from device'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete from device'));
    await tester.pumpAndSettle();
    expect(pending.all, isEmpty);
  });
}
