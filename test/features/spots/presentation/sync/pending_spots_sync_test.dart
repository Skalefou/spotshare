import 'dart:ui' show AppLifecycleState;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_sync.dart';

import '../../../../helpers/fakes.dart';

void main() {
  late FakePendingSpotRepository pending;
  late FakeConnectivityService connectivity;
  late MockSpotRepository spots;
  late FakeBackgroundSyncScheduler background;

  setUpAll(registerFallbacks);

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    pending = FakePendingSpotRepository();
    connectivity = FakeConnectivityService(online: false);
    spots = MockSpotRepository();
    background = FakeBackgroundSyncScheduler();
    when(() => spots.createSpot(any())).thenAnswer((_) async {});
    await pending.add(testSpot, const []);
  });

  ProviderContainer startSync({AuthUser? user = testUser}) {
    final container = ProviderContainer.test(
      overrides: [
        connectivityServiceProvider.overrideWithValue(connectivity),
        authStateProvider.overrideWith((ref) => Stream.value(user)),
        pendingSpotRepositoryProvider.overrideWithValue(pending),
        spotRepositoryProvider.overrideWithValue(spots),
        backgroundSyncSchedulerProvider.overrideWithValue(background),
        photoStorageRepositoryProvider.overrideWithValue(
          MockPhotoStorageRepository(),
        ),
      ],
    );
    // Comme dans app.dart : sans écouteur, le provider serait en pause.
    container.listen(pendingSpotsSyncProvider, (_, _) {});
    return container;
  }

  test('publishes the queue as soon as the network is back', () async {
    startSync();
    await pumpEventQueue();
    expect(pending.all, hasLength(1));

    connectivity.online = true;
    await pumpEventQueue();

    expect(pending.all, isEmpty);
    verify(() => spots.createSpot(any())).called(1);
  });

  test('publishes at launch when already online', () async {
    connectivity.online = true;
    startSync();
    await pumpEventQueue();

    expect(pending.all, isEmpty);
  });

  test('does nothing when nobody is signed in', () async {
    connectivity.online = true;
    startSync(user: null);
    await pumpEventQueue();

    verifyNever(() => spots.createSpot(any()));
  });

  test('tries again when the app comes back to the foreground', () async {
    when(() => spots.createSpot(any())).thenThrow(const NetworkFailure());
    connectivity.online = true; // Wi-Fi sans Internet
    startSync();
    await pumpEventQueue();
    expect(pending.all, hasLength(1));

    when(() => spots.createSpot(any())).thenAnswer((_) async {});
    TestWidgetsFlutterBinding.instance
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();

    expect(pending.all, isEmpty);
  });

  test('hands over to a background task while the app is hidden', () async {
    startSync(); // hors-ligne, un spot en attente
    await pumpEventQueue();
    final binding = TestWidgetsFlutterBinding.instance
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await pumpEventQueue();
    expect(background.isScheduled, isTrue);

    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
    expect(background.isScheduled, isFalse);
  });

  test('schedules nothing when the queue is empty', () async {
    await pending.remove(testSpot.id);
    startSync();
    await pumpEventQueue();
    TestWidgetsFlutterBinding.instance
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await pumpEventQueue();

    expect(background.isScheduled, isFalse);
    TestWidgetsFlutterBinding.instance
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpEventQueue();
  });

  test('retry sends a rejected spot again', () async {
    await pending.setStatus(testSpot.id, PendingSpotStatus.failed);
    connectivity.online = true;
    final container = startSync();
    await pumpEventQueue();
    expect(pending.all, hasLength(1)); // jamais renvoyé tout seul

    await container.read(pendingSpotsSyncProvider.notifier).retry(testSpot.id);
    await pumpEventQueue();

    expect(pending.all, isEmpty);
  });

  test('discard removes the spot from the device', () async {
    final container = startSync();

    await container
        .read(pendingSpotsSyncProvider.notifier)
        .discard(testSpot.id);

    expect(pending.all, isEmpty);
  });
}
