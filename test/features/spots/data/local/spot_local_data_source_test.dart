import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/data/local/spot_local_data_source.dart';
import 'package:spotshare/features/spots/domain/spot.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/test_database.dart';

void main() {
  late SpotLocalDataSource local;

  setUp(() => local = SpotLocalDataSource(createTestDatabase()));

  Spot spot(String id, {required int day, String title = 'Spot'}) => testSpot
      .copyWith(id: id, title: title, createdAt: DateTime(2026, 12, day));

  Future<List<String>> cachedIds() async => [
    for (final s in await local.watchRecent(50).first) s.id,
  ];

  test('watchRecent returns the newest spots first, up to the limit', () async {
    await local.save([spot('a', day: 1), spot('c', day: 3), spot('b', day: 2)]);

    final result = await local.watchRecent(2).first;

    expect(result.map((s) => s.id), ['c', 'b']);
  });

  test('saving a spot twice updates it instead of duplicating it', () async {
    await local.save([spot('a', day: 1, title: 'Avant')]);
    await local.save([spot('a', day: 1, title: 'Après')]);

    final result = await local.watchRecent(50).first;

    expect(result.single.title, 'Après');
  });

  test('watch emits null, then the spot once cached', () async {
    final emitted = expectLater(
      local.watch('a').map((s) => s?.id),
      emitsInOrder([null, 'a']),
    );
    await pumpEventQueue();
    await local.save([spot('a', day: 1)]);
    await emitted;
  });

  group('spots of an author', () {
    Spot by(String author, String id, {required int day}) =>
        spot(id, day: day).copyWith(authorId: author);

    test('watchByAuthor returns only their spots, newest first', () async {
      await local.save([
        by('ada', 'a', day: 1),
        by('grace', 'b', day: 2),
        by('ada', 'c', day: 3),
      ]);

      final result = await local.watchByAuthor('ada').first;

      expect(result.map((s) => s.id), ['c', 'a']);
    });

    test('replaceByAuthor keeps the spots of other authors', () async {
      await local.save([
        by('ada', 'deleted', day: 1),
        by('grace', 'b', day: 2),
      ]);

      await local.replaceByAuthor('ada', [by('ada', 'c', day: 3)]);

      expect(await cachedIds(), ['c', 'b']);
    });
  });

  group('replaceRecent', () {
    test('removes spots deleted on the server', () async {
      await local.save([spot('a', day: 1), spot('b', day: 2)]);

      await local.replaceRecent([spot('b', day: 2)], limit: 50);

      expect(await cachedIds(), ['b']);
    });

    test('keeps spots older than a full window', () async {
      await local.save([
        spot('old', day: 1),
        spot('deleted', day: 5),
        spot('b', day: 4),
      ]);

      await local.replaceRecent([
        spot('c', day: 6),
        spot('b', day: 4),
      ], limit: 2);

      expect(await cachedIds(), ['c', 'b', 'old']);
    });

    test('empties the cache when the server has no spot left', () async {
      await local.save([spot('a', day: 1)]);

      await local.replaceRecent(const [], limit: 50);

      expect(await cachedIds(), isEmpty);
    });
  });
}
