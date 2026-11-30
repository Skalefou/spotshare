import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/map/domain/nearby_spot.dart';
import 'package:spotshare/features/map/presentation/map_providers.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../helpers/fakes.dart';

void main() {
  const paris = GeoPosition(latitude: 48.8566, longitude: 2.3522);
  const lyon = GeoPosition(latitude: 45.7640, longitude: 4.8357);

  final near = testSpot.copyWith(
    id: 'near',
    position: const GeoPosition(latitude: 48.8600, longitude: 2.3500),
  );
  final mid = testSpot.copyWith(
    id: 'mid',
    position: const GeoPosition(latitude: 48.9000, longitude: 2.3522),
  );
  final far = testSpot.copyWith(id: 'far', position: lyon);

  test('distanceTo uses the haversine formula', () {
    // Paris → Lyon ≈ 392 km à vol d'oiseau.
    expect(paris.distanceTo(lyon) / 1000, closeTo(392, 2));
    expect(paris.distanceTo(paris), 0);
  });

  group('filterNearbySpots', () {
    test('keeps spots within the radius, nearest first', () {
      final result = filterNearbySpots(
        [far, mid, near],
        origin: paris,
        radiusMeters: 10000,
      );
      expect(result.map((s) => s.spot.id), ['near', 'mid']);
      expect(result.first.distanceMeters, lessThan(500));
    });

    test('without radius, keeps every spot sorted by distance', () {
      final result = filterNearbySpots([far, near], origin: paris);
      expect(result.map((s) => s.spot.id), ['near', 'far']);
    });

    test('without position, keeps every spot with no distance', () {
      final result = filterNearbySpots([far, near]);
      expect(result, hasLength(2));
      expect(result.every((s) => s.distanceMeters == null), isTrue);
    });
  });

  group('nearbySpotsProvider', () {
    ProviderContainer container({required Future<GeoPosition> position}) {
      final c = ProviderContainer(
        overrides: [
          recentSpotsProvider.overrideWith(
            (ref) => Stream.value([far, mid, near]),
          ),
          currentPositionProvider.overrideWith((ref) => position),
        ],
      );
      addTearDown(c.dispose);
      c.listen(nearbySpotsProvider, (_, _) {});
      return c;
    }

    test('filters with the selected radius', () async {
      final c = container(position: Future.value(paris));
      await c.read(currentPositionProvider.future);

      c.read(mapRadiusProvider.notifier).select(1);
      expect(
        (await c.read(nearbySpotsProvider.future)).map((s) => s.spot.id),
        ['near'],
      );

      c.read(mapRadiusProvider.notifier).select(null);
      expect(await c.read(nearbySpotsProvider.future), hasLength(3));
    });

    test('shows every spot when location is unavailable', () async {
      final c = container(
        position: Future.error(
          const LocationFailure(LocationFailureReason.permissionDenied),
        ),
      );
      await expectLater(
        c.read(currentPositionProvider.future),
        throwsA(isA<LocationFailure>()),
      );
      expect(await c.read(nearbySpotsProvider.future), hasLength(3));
    });
  });
}
