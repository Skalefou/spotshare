import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';
import 'package:spotshare/features/spots/domain/spot_draft.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/domain/spot_validators.dart';
import 'package:spotshare/features/spots/domain/usecases/save_spot.dart';
import 'package:spotshare/features/spots/domain/usecases/sync_pending_spots.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockSpotRepository spots;
  late MockPhotoStorageRepository storage;
  late FakePendingSpotRepository pending;
  late FakeConnectivityService connectivity;
  late SaveSpot saveSpot;

  setUpAll(registerFallbacks);

  setUp(() {
    spots = MockSpotRepository();
    storage = MockPhotoStorageRepository();
    pending = FakePendingSpotRepository();
    connectivity = FakeConnectivityService();
    saveSpot = SaveSpot(
      spots,
      pending,
      SyncPendingSpots(pending, spots, storage),
      connectivity,
    );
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
    ).thenAnswer((_) async => 'https://storage/uploaded.jpg');
    when(() => storage.delete(any())).thenAnswer((_) async {});
  });

  SpotDraft draft({List<SpotPhoto>? photos, String title = ' Mon spot '}) =>
      SpotDraft(
        title: title,
        description: 'Une belle vue',
        category: SpotCategory.viewpoint,
        address: 'Paris',
        position: const GeoPosition(latitude: 48.85, longitude: 2.35),
        tags: const ['vue'],
        photos: photos ?? [LocalPhoto(tinyPng)],
      );

  test('creates a spot after uploading its local photos', () async {
    final saved = await saveSpot(
      draft: draft(),
      authorId: 'uid-1',
      authorName: 'Ada',
    );

    expect(saved, (id: 'new-id', isPending: false));
    expect(pending.all, isEmpty); // publié : plus rien en attente
    verify(
      () => storage.upload(
        uid: 'uid-1',
        spotId: 'new-id',
        bytes: tinyPng,
        contentType: 'image/jpeg',
      ),
    ).called(1);
    final created =
        verify(() => spots.createSpot(captureAny())).captured.single as Spot;
    expect(created.title, 'Mon spot'); // espaces retirés
    expect(created.photoUrls, ['https://storage/uploaded.jpg']);
    expect(created.authorName, 'Ada');
  });

  test('updates an existing spot and deletes removed photos', () async {
    final existing = testSpot; // photos 1.jpg et 2.jpg
    await saveSpot(
      draft: draft(
        photos: [
          const RemotePhoto('https://example.com/1.jpg'),
          LocalPhoto(tinyPng),
        ],
      ),
      authorId: 'uid-1',
      authorName: 'Ada',
      existing: existing,
    );

    final updated =
        verify(() => spots.updateSpot(captureAny())).captured.single as Spot;
    expect(updated.id, existing.id);
    expect(updated.photoUrls, [
      'https://example.com/1.jpg',
      'https://storage/uploaded.jpg',
    ]);
    verify(() => storage.delete('https://example.com/2.jpg')).called(1);
    verifyNever(() => spots.createSpot(any()));
  });

  group('offline', () {
    test('keeps a new spot on the device without calling the server', () async {
      connectivity.online = false;

      final saved = await saveSpot(
        draft: draft(),
        authorId: 'uid-1',
        authorName: 'Ada',
      );

      expect(saved, (id: 'new-id', isPending: true));
      expect(pending.all.single.spot.title, 'Mon spot');
      expect(pending.all.single.photos, hasLength(1));
      verifyNever(() => spots.createSpot(any()));
    });

    test('keeps the spot when the connection drops while sending', () async {
      when(() => spots.createSpot(any())).thenThrow(const NetworkFailure());

      final saved = await saveSpot(
        draft: draft(),
        authorId: 'uid-1',
        authorName: 'Ada',
      );

      expect(saved.isPending, isTrue);
      expect(pending.all, hasLength(1));
    });

    test('keeps an edit on the device, with the photos to delete', () async {
      connectivity.online = false;

      final saved = await saveSpot(
        draft: draft(photos: [const RemotePhoto('https://example.com/1.jpg')]),
        authorId: 'uid-1',
        authorName: 'Ada',
        existing: testSpot, // photos 1.jpg et 2.jpg
      );

      expect(saved, (id: testSpot.id, isPending: true));
      final edit = pending.all.single;
      expect(edit.isEdit, isTrue);
      expect(edit.spot.title, 'Mon spot');
      expect(edit.removedPhotoUrls, ['https://example.com/2.jpg']);
      verifyNever(() => spots.updateSpot(any()));
      verifyNever(() => storage.delete(any())); // rien avant la publication
    });
  });

  test('a spot rejected by the server does not stay in the queue', () async {
    when(() => spots.createSpot(any())).thenThrow(const PermissionFailure());

    await expectLater(
      saveSpot(draft: draft(), authorId: 'uid-1', authorName: 'Ada'),
      throwsA(isA<PermissionFailure>()),
    );
    expect(pending.all, isEmpty);
  });

  test('rejects an invalid draft without touching the backend', () async {
    await expectLater(
      saveSpot(
        draft: draft(photos: []),
        authorId: 'u',
        authorName: 'A',
      ),
      throwsA(isA<ValidationFailure>()),
    );
    verifyNever(() => spots.newSpotId());
  });

  group('SpotValidators', () {
    test('title', () {
      expect(SpotValidators.title(''), TitleError.empty);
      expect(SpotValidators.title('ab'), TitleError.tooShort);
      expect(SpotValidators.title('a' * 81), TitleError.tooLong);
      expect(SpotValidators.title('Café'), isNull);
    });

    test('tags are normalized and checked', () {
      expect(SpotValidators.normalizeTag('  #Brunch '), 'brunch');
      expect(SpotValidators.newTag('#Brunch', ['brunch']), TagError.duplicate);
      expect(SpotValidators.newTag('a' * 21, []), TagError.tooLong);
      expect(
        SpotValidators.newTag('x', List.generate(10, (i) => 't$i')),
        TagError.tooMany,
      );
      expect(SpotValidators.newTag('wifi', []), isNull);
    });
  });
}
