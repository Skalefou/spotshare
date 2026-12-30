import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/offline/remote_snapshot.dart';
import 'package:spotshare/features/spots/data/local/spot_local_data_source.dart';
import 'package:spotshare/features/spots/data/spot_remote_data_source.dart';
import 'package:spotshare/features/spots/data/spot_repository_impl.dart';
import 'package:spotshare/features/spots/domain/spot.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/test_database.dart';

class _MockRemote extends Mock implements SpotRemoteDataSource {}

/// Comportement hors-ligne : Firestore est simulé pour contrôler l'origine
/// (cache ou serveur) de chaque réponse, la base locale est réelle.
void main() {
  late _MockRemote remote;
  late SpotLocalDataSource local;
  late SpotRepositoryImpl repository;

  setUp(() {
    remote = _MockRemote();
    local = SpotLocalDataSource(createTestDatabase());
    repository = SpotRepositoryImpl(remote, local);
  });

  group('watchRecentSpots', () {
    late StreamController<RemoteSnapshot<List<Spot>>> server;

    setUp(() {
      server = StreamController();
      when(() => remote.watchRecent(any())).thenAnswer((_) => server.stream);
    });

    test('shows cached spots while the server is unreachable', () async {
      await local.save([testSpot]);

      expect(await repository.watchRecentSpots().first, [testSpot]);
    });

    test('an empty Firestore cache does not wipe the local spots', () async {
      await local.save([testSpot]);
      final subscription = repository.watchRecentSpots().listen((_) {});
      addTearDown(subscription.cancel);

      server.add((value: const [], isFromCache: true));
      await pumpEventQueue();

      expect(await local.watchRecent(50).first, [testSpot]);
    });

    test('server spots are stored for later', () async {
      server.add((value: [testSpot], isFromCache: false));

      expect(await repository.watchRecentSpots().first, [testSpot]);
      expect(await local.watchRecent(50).first, [testSpot]);
    });

    test('a spot deleted on the server disappears', () async {
      final other = testSpot.copyWith(id: 'spot-2', title: 'Autre');
      await local.save([testSpot, other]);
      final emitted = <List<String>>[];
      final subscription = repository.watchRecentSpots().listen(
        (spots) => emitted.add([for (final s in spots) s.id]),
      );
      addTearDown(subscription.cancel);
      await pumpEventQueue();

      server.add((value: [other], isFromCache: false));
      await pumpEventQueue();

      expect(emitted.last, ['spot-2']);
    });
  });
}
