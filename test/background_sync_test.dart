import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/background_sync.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';

import 'helpers/fakes.dart';

void main() {
  late FakePendingSpotRepository pending;
  late MockSpotRepository spots;

  setUpAll(registerFallbacks);

  setUp(() async {
    pending = FakePendingSpotRepository();
    spots = MockSpotRepository();
    when(() => spots.createSpot(any())).thenAnswer((_) async {});
    await pending.add(testSpot, const []);
  });

  Future<bool> run({AuthUser? user = testUser}) => syncInBackground(
    ProviderContainer.test(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(user)),
        pendingSpotRepositoryProvider.overrideWithValue(pending),
        spotRepositoryProvider.overrideWithValue(spots),
        photoStorageRepositoryProvider.overrideWithValue(
          MockPhotoStorageRepository(),
        ),
      ],
    ),
  );

  test('publishes the pending spots', () async {
    expect(await run(), isTrue);
    expect(pending.all, isEmpty);
  });

  test('asks to run again when the network drops', () async {
    when(() => spots.createSpot(any())).thenThrow(const NetworkFailure());

    expect(await run(), isFalse);
    expect(pending.all, hasLength(1));
  });

  test('does not insist on a rejected spot', () async {
    when(() => spots.createSpot(any())).thenThrow(const PermissionFailure());

    expect(await run(), isTrue);
  });

  test('does nothing when nobody is signed in', () async {
    expect(await run(user: null), isTrue);
    verifyNever(() => spots.createSpot(any()));
  });
}
