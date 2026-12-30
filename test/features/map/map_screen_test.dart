import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/map/presentation/map_providers.dart';
import 'package:spotshare/features/map/presentation/map_screen.dart';
import 'package:spotshare/features/map/presentation/widgets/selected_spot_card.dart';
import 'package:spotshare/features/map/presentation/widgets/spot_marker.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/presentation/spot_providers.dart';

import '../../helpers/fakes.dart';
import '../../helpers/pump_app.dart';

void main() {
  const paris = GeoPosition(latitude: 48.8566, longitude: 2.3522);

  Future<void> pumpMap(
    WidgetTester tester, {
    required List<Spot> spots,
    Future<GeoPosition> Function()? position,
    Stream<List<Spot>> Function()? spotsStream,
  }) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      const MapScreen(),
      overrides: [
        recentSpotsProvider.overrideWith(
          (ref) => spotsStream?.call() ?? Stream.value(spots),
        ),
        currentPositionProvider.overrideWith(
          (ref) => position?.call() ?? Future.value(paris),
        ),
      ],
    );
    // Laisse le temps aux providers et aux animations de la carte.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Spot spotAt(String id, double lat, double lng) => testSpot.copyWith(
        id: id,
        title: 'Spot $id',
        position: GeoPosition(latitude: lat, longitude: lng),
      );

  testWidgets('shows one marker per spot when they are far apart', (
    tester,
  ) async {
    await pumpMap(
      tester,
      spots: [spotAt('a', 48.8600, 2.3300), spotAt('b', 48.8400, 2.3800)],
    );
    expect(find.byType(SpotMarker), findsNWidgets(2));
    expect(find.byType(ClusterBubble), findsNothing);
  });

  testWidgets('groups very close spots into a cluster', (tester) async {
    await pumpMap(
      tester,
      spots: [
        spotAt('a', 48.85660, 2.35220),
        spotAt('b', 48.85661, 2.35221),
        spotAt('c', 48.85662, 2.35222),
      ],
    );
    expect(find.byType(ClusterBubble), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('tapping a marker shows the spot preview', (tester) async {
    await pumpMap(tester, spots: [spotAt('a', 48.8600, 2.3500)]);

    await tester.tap(find.byType(SpotMarker));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SelectedSpotCard), findsOneWidget);
    expect(find.text('Spot a'), findsOneWidget);
  });

  testWidgets('a marker announces its spot and is easy to tap', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpMap(tester, spots: [spotAt('a', 48.8600, 2.3500)]);

    final marker = tester.getSemantics(find.bySemanticsLabel('Spot a'));
    expect(marker, isSemantics(isButton: true, hasTapAction: true));
    expect(marker.rect.size, const Size(48, 48));
    semantics.dispose();
  });

  testWidgets('explains a denied permission and offers a retry', (
    tester,
  ) async {
    await pumpMap(
      tester,
      spots: [spotAt('a', 48.8600, 2.3500)],
      position: () => Future.error(
        const LocationFailure(LocationFailureReason.permissionDenied),
      ),
    );
    expect(find.text('Location permission denied.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    // Sans position, les spots restent affichés.
    expect(find.byType(SpotMarker), findsOneWidget);
  });

  testWidgets('hints when no spot is in the selected radius', (tester) async {
    await pumpMap(tester, spots: [spotAt('lyon', 45.7640, 4.8357)]);
    expect(
      find.text('No spots in this area. Try a wider radius.'),
      findsOneWidget,
    );

    await tester.tap(find.text('All'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('No spots in this area. Try a wider radius.'), findsNothing);
  });

  testWidgets('the location button brings the map back to the user', (
    tester,
  ) async {
    await pumpMap(tester, spots: const []);
    final camera = tester
        .widget<FlutterMap>(find.byType(FlutterMap))
        .mapController!;
    camera.move(const LatLng(45.7640, 4.8357), 12);
    await tester.pump();

    await tester.tap(find.byTooltip('My location'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(camera.camera.center.latitude, closeTo(paris.latitude, 0.001));
    expect(camera.camera.center.longitude, closeTo(paris.longitude, 0.001));
  });

  testWidgets('keeps the map visible when spots cannot be loaded', (
    tester,
  ) async {
    await pumpMap(
      tester,
      spots: const [],
      spotsStream: () => Stream.error(const PermissionFailure()),
    );

    expect(find.byType(FlutterMap), findsOneWidget);
    expect(find.text('You are not allowed to do this.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
