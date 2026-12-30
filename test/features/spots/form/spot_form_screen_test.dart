import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/map/domain/location_repository.dart';
import 'package:spotshare/features/map/presentation/map_providers.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/presentation/form/spot_form_screen.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

class MockLocationRepository extends Mock implements LocationRepository {}


void main() {
  late MockSpotRepository spots;
  late MockPhotoStorageRepository storage;
  late MockGeocodingRepository geocoding;
  late MockLocationRepository location;
  String? savedId;

  const paris = GeoPosition(latitude: 48.8566, longitude: 2.3522);

  setUpAll(registerFallbacks);

  setUp(() {
    savedId = null;
    spots = MockSpotRepository();
    storage = MockPhotoStorageRepository();
    geocoding = MockGeocodingRepository();
    location = MockLocationRepository();
    when(() => spots.newSpotId()).thenReturn('new-id');
    when(() => spots.createSpot(any())).thenAnswer((_) async {});
    when(() => spots.updateSpot(any())).thenAnswer((_) async {});
    when(
      () => storage.upload(
        uid: any(named: 'uid'),
        spotId: any(named: 'spotId'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    ).thenAnswer((_) async => 'https://storage/photo.jpg');
    when(() => location.currentPosition()).thenAnswer((_) async => paris);
    when(() => geocoding.reverse(any()))
        .thenAnswer((_) async => 'Place de l\'Hôtel de Ville, Paris');
  });

  Future<void> pumpForm(
    WidgetTester tester, {
    Spot? existing,
    // Écran haut par défaut : tout le formulaire est visible sans défiler.
    Size screen = const Size(800, 2400),
  }) async {
    tester.view.physicalSize = screen;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpApp(
      SpotFormScreen(
        existing: existing,
        initialPhotos: [
          for (final url in existing?.photoUrls ?? <String>[]) RemotePhoto(url),
        ],
        onSaved: (saved) => savedId = saved.id,
      ),
      overrides: [
        spotRepositoryProvider.overrideWithValue(spots),
        photoStorageRepositoryProvider.overrideWithValue(storage),
        pendingSpotRepositoryProvider.overrideWithValue(
          FakePendingSpotRepository(),
        ),
        connectivityServiceProvider.overrideWithValue(
          FakeConnectivityService(),
        ),
        geocodingRepositoryProvider.overrideWithValue(geocoding),
        photoPickerProvider.overrideWithValue(FakePhotoPicker()),
        locationRepositoryProvider.overrideWithValue(location),
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        currentProfileProvider.overrideWith((ref) => Stream.value(testProfile)),
      ],
    );
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  testWidgets('shows every missing field on submit', (tester) async {
    await pumpForm(tester);

    await tester.tap(find.text('Publish spot'));
    await tester.pump();

    expect(find.text('Add at least one photo.'), findsOneWidget);
    expect(find.text('Please enter a title.'), findsOneWidget);
    expect(find.text('Please describe this spot.'), findsOneWidget);
    expect(find.text('Choose a category.'), findsOneWidget);
    expect(find.text('Set the location of the spot.'), findsOneWidget);
    verifyNever(() => spots.createSpot(any()));
  });

  testWidgets('validates the title in real time', (tester) async {
    await pumpForm(tester);
    await tester.enterText(field('Title'), 'ab');
    await tester.pump();
    expect(find.text('At least 3 characters.'), findsOneWidget);
  });

  testWidgets('touching a field does not flag the others', (tester) async {
    await pumpForm(tester);
    await tester.enterText(field('Title'), 'Belvédère');
    await tester.tap(find.text('Viewpoint'));
    await tester.pump();

    expect(find.text('Add at least one photo.'), findsNothing);
    expect(find.text('Please describe this spot.'), findsNothing);
    expect(find.text('Set the location of the spot.'), findsNothing);
  });

  testWidgets('clears the error of a field once it is fixed', (tester) async {
    await pumpForm(tester);
    await tester.tap(find.text('Publish spot'));
    await tester.pump();

    await tester.tap(find.text('Viewpoint'));
    await tester.pump();

    expect(find.text('Choose a category.'), findsNothing);
    expect(find.text('Please describe this spot.'), findsOneWidget);
  });

  testWidgets('rejects duplicate tags', (tester) async {
    await pumpForm(tester);
    final tagInput = find.widgetWithText(TextField, 'Add a tag and press Enter');

    await tester.enterText(tagInput, 'Brunch');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text('#brunch'), findsOneWidget);

    await tester.enterText(tagInput, '#brunch');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text('This tag is already added.'), findsOneWidget);
  });

  testWidgets('publishes a complete spot', (tester) async {
    await pumpForm(tester);

    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();
    await tester.enterText(field('Title'), 'Belvédère');
    await tester.enterText(field('Description'), 'Vue sur tout Paris');
    await tester.tap(find.text('Viewpoint'));
    await tester.tap(find.text('Use my location'));
    await tester.pumpAndSettle();
    expect(find.text('Place de l\'Hôtel de Ville, Paris'), findsOneWidget);

    await tester.tap(find.text('Publish spot'));
    await tester.pumpAndSettle();

    final created =
        verify(() => spots.createSpot(captureAny())).captured.single as Spot;
    expect(created.title, 'Belvédère');
    expect(created.position, paris);
    expect(created.address, 'Place de l\'Hôtel de Ville, Paris');
    expect(created.photoUrls, ['https://storage/photo.jpg']);
    expect(created.authorName, 'Ada');
    expect(savedId, 'new-id');
  });

  // Sur un téléphone, les photos sont hors de l'écran quand on publie.
  testWidgets('publishes the photos after scrolling down', (tester) async {
    await pumpForm(tester, screen: const Size(400, 700));

    Future<void> tapOn(String label) async {
      await tester.scrollUntilVisible(
        find.text(label),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tapOn('Gallery');
    await tester.enterText(field('Title'), 'Belvédère');
    await tester.enterText(field('Description'), 'Vue sur tout Paris');
    await tapOn('Viewpoint');
    await tapOn('Use my location');
    await tapOn('Publish spot');

    final created =
        verify(() => spots.createSpot(captureAny())).captured.single as Spot;
    expect(created.photoUrls, ['https://storage/photo.jpg']);
    expect(savedId, 'new-id');
  });

  testWidgets('prefills the form when editing', (tester) async {
    await pumpForm(tester, existing: testSpot);

    expect(find.text('Edit spot'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, testSpot.title), findsOneWidget);
    expect(find.text('#wifi'), findsOneWidget);
    expect(find.text(testSpot.address), findsOneWidget);

    await tester.tap(find.text('Save changes'));
    await tester.pumpAndSettle();
    verify(() => spots.updateSpot(any())).called(1);
  });
}
