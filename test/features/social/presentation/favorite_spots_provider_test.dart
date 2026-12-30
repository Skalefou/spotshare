import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/social/presentation/social_providers.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../../helpers/fakes.dart';

void main() {
  final older = testSpot.copyWith(id: 'old', createdAt: DateTime(2026, 11, 1));
  final newer = testSpot.copyWith(id: 'new', createdAt: DateTime(2026, 11, 2));

  ProviderContainer container({
    required Stream<Set<String>> ids,
    Map<String, Stream<Spot?>> spots = const {},
  }) {
    final c = ProviderContainer(
      retry: (_, _) => null,
      overrides: [
        favoriteSpotIdsProvider.overrideWith((ref) => ids),
        for (final MapEntry(:key, :value) in spots.entries)
          spotDetailsProvider(key).overrideWith((ref) => value),
      ],
    );
    addTearDown(c.dispose);
    c.listen(favoriteSpotsProvider, (_, _) {});
    return c;
  }

  test('lists the favorites, newest first, without deleted spots', () async {
    final c = container(
      ids: Stream.value({'old', 'gone', 'new'}),
      spots: {
        'old': Stream.value(older),
        'gone': Stream.value(null),
        'new': Stream.value(newer),
      },
    );
    await pumpEventQueue();

    expect(c.read(favoriteSpotsProvider).value, [newer, older]);
  });

  test('is loading until a first favorite has been read', () async {
    final slow = StreamController<Spot?>();
    addTearDown(slow.close);
    final c = container(ids: Stream.value({'new'}), spots: {'new': slow.stream});
    await pumpEventQueue();
    expect(c.read(favoriteSpotsProvider), isA<AsyncLoading<List<Spot>>>());

    slow.add(newer);
    await pumpEventQueue();
    expect(c.read(favoriteSpotsProvider).value, [newer]);
  });

  test('keeps the known favorites while another one is read', () async {
    final slow = StreamController<Spot?>();
    addTearDown(slow.close);
    final c = container(
      ids: Stream.value({'old', 'new'}),
      spots: {'old': Stream.value(older), 'new': slow.stream},
    );
    await pumpEventQueue();
    expect(c.read(favoriteSpotsProvider).value, [older]);

    slow.add(newer);
    await pumpEventQueue();
    expect(c.read(favoriteSpotsProvider).value, [newer, older]);
  });

  test('reports an error when the favorites cannot be read', () async {
    final c = container(ids: Stream.error(Exception('boom')));
    await pumpEventQueue();

    expect(c.read(favoriteSpotsProvider).hasError, isTrue);
  });
}
