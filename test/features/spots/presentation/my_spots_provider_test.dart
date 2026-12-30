import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockSpotRepository spots;

  setUp(() {
    spots = MockSpotRepository();
    when(
      () => spots.watchSpotsByAuthor(any()),
    ).thenAnswer((_) => Stream.value([testSpot]));
  });

  Future<ProviderContainer> containerFor(AuthUser? user) async {
    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(user)),
        spotRepositoryProvider.overrideWithValue(spots),
      ],
    );
    addTearDown(container.dispose);
    container.listen(authStateProvider, (_, _) {});
    await container.read(authStateProvider.future);
    container.listen(mySpotsProvider, (_, _) {});
    return container;
  }

  test('reads the spots of the signed-in user', () async {
    final container = await containerFor(testUser);

    expect(await container.read(mySpotsProvider.future), [testSpot]);
    verify(() => spots.watchSpotsByAuthor(testUser.uid)).called(1);
  });

  test('is empty when signed out', () async {
    final container = await containerFor(null);

    expect(await container.read(mySpotsProvider.future), isEmpty);
    verifyNever(() => spots.watchSpotsByAuthor(any()));
  });
}
