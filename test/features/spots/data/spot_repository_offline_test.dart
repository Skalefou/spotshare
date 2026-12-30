import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/offline/remote_snapshot.dart';
import 'package:spotshare/features/spots/data/local/spot_image_prefetcher.dart';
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

    test('prefetches covers once the server has answered', () async {
      final downloads = <String>[];
      final repository = SpotRepositoryImpl(
        remote,
        local,
        SpotImagePrefetcher((url) async => downloads.add(url)),
      );
      final subscription = repository.watchRecentSpots().listen((_) {});
      addTearDown(subscription.cancel);

      server.add((value: [testSpot], isFromCache: true));
      await pumpEventQueue();
      expect(downloads, isEmpty);

      server.add((value: [testSpot], isFromCache: false));
      await pumpEventQueue();
      expect(downloads, [testSpot.coverUrl]);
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

  group('watchSpotsByAuthor', () {
    late StreamController<RemoteSnapshot<List<Spot>>> server;

    setUp(() {
      server = StreamController();
      when(() => remote.watchByAuthor('uid-1')).thenAnswer((_) => server.stream);
    });

    test('only the server can remove a cached spot', () async {
      await local.save([testSpot]);
      final emitted = <List<Spot>>[];
      final subscription = repository
          .watchSpotsByAuthor('uid-1')
          .listen(emitted.add);
      addTearDown(subscription.cancel);

      server.add((value: const [], isFromCache: true));
      await pumpEventQueue();
      expect(emitted, [
        [testSpot],
      ]);

      server.add((value: const [], isFromCache: false));
      await pumpEventQueue();
      expect(emitted.last, isEmpty);
    });
  });

  group('watchSpot', () {
    late StreamController<RemoteSnapshot<Spot?>> server;

    setUp(() {
      server = StreamController();
      when(() => remote.watch('spot-1')).thenAnswer((_) => server.stream);
    });

    test('opens a cached spot without network', () async {
      await local.save([testSpot]);

      expect(await repository.watchSpot('spot-1').first, testSpot);
    });

    test('keeps the spot when only the Firestore cache misses it', () async {
      await local.save([testSpot]);
      final emitted = <Spot?>[];
      final subscription = repository.watchSpot('spot-1').listen(emitted.add);
      addTearDown(subscription.cancel);

      server.add((value: null, isFromCache: true));
      await pumpEventQueue();
      expect(emitted, [testSpot]);

      server.add((value: null, isFromCache: false));
      await pumpEventQueue();
      expect(emitted, [testSpot, null]);
    });

    test('reports an unknown spot instead of loading forever', () async {
      server.add((value: null, isFromCache: false));

      expect(await repository.watchSpot('spot-1').first, isNull);
    });
  });
}
