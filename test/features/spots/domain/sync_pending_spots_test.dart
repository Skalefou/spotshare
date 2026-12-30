import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/domain/usecases/sync_pending_spots.dart';

import '../../../helpers/fakes.dart';

void main() {
  late FakePendingSpotRepository pending;
  late MockSpotRepository spots;
  late MockPhotoStorageRepository storage;
  late SyncPendingSpots sync;

  setUpAll(registerFallbacks);

  setUp(() {
    pending = FakePendingSpotRepository();
    spots = MockSpotRepository();
    storage = MockPhotoStorageRepository();
    sync = SyncPendingSpots(pending, spots, storage);
    when(() => spots.createSpot(any())).thenAnswer((_) async {});
  });

  When<Future<String>> whenUpload() => when(
    () => storage.upload(
      uid: any(named: 'uid'),
      spotId: any(named: 'spotId'),
      bytes: any(named: 'bytes'),
      contentType: any(named: 'contentType'),
    ),
  );

  Future<void> enqueue(String id, {int photos = 1}) => pending.add(
    testSpot.copyWith(id: id, photoUrls: const []),
    List.generate(photos, (_) => LocalPhoto(tinyPng)),
  );

  List<Spot> createdSpots() =>
      verify(() => spots.createSpot(captureAny())).captured.cast<Spot>();

  test('uploads the photos, creates the spots and empties the queue', () async {
    whenUpload().thenAnswer((_) async => 'https://storage/photo.jpg');
    await enqueue('a');
    await enqueue('b');

    expect(await sync('uid-1'), 2);

    final created = createdSpots();
    expect(created.map((s) => s.id), ['a', 'b']);
    expect(created.first.photoUrls, ['https://storage/photo.jpg']);
    expect(pending.all, isEmpty);
  });

  test('stops and keeps the queue when the network drops', () async {
    whenUpload().thenThrow(const NetworkFailure());
    await enqueue('a');
    await enqueue('b');

    expect(await sync('uid-1'), 0);

    expect(pending.all.map((p) => p.status), [
      PendingSpotStatus.waiting,
      PendingSpotStatus.waiting,
    ]);
    // Un seul essai : le second spot n'a pas été tenté.
    verify(
      () => storage.upload(
        uid: any(named: 'uid'),
        spotId: any(named: 'spotId'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    ).called(1);
  });

  test('resumes after the last uploaded photo', () async {
    final answers = [
      () async => 'https://storage/0.jpg',
      () async => throw const NetworkFailure(),
      () async => 'https://storage/1.jpg',
    ];
    whenUpload().thenAnswer((_) => answers.removeAt(0)());
    await enqueue('a', photos: 2);

    await sync('uid-1'); // coupure à la 2e photo
    await sync('uid-1');

    expect(answers, isEmpty); // la 1re photo n'est pas renvoyée
    expect(createdSpots().single.photoUrls, [
      'https://storage/0.jpg',
      'https://storage/1.jpg',
    ]);
  });

  test('a rejected spot is marked failed and does not block others', () async {
    whenUpload().thenAnswer((_) async => 'https://storage/photo.jpg');
    when(
      () => spots.createSpot(any(that: predicate<Spot>((s) => s.id == 'bad'))),
    ).thenThrow(const PermissionFailure());
    await enqueue('bad');
    await enqueue('good');

    expect(await sync('uid-1'), 1);

    expect(pending.all.single.spot.id, 'bad');
    expect(pending.all.single.status, PendingSpotStatus.failed);
  });

  test('an edit updates the spot, then deletes the removed photos', () async {
    whenUpload().thenAnswer((_) async => 'https://storage/new.jpg');
    when(() => spots.updateSpot(any())).thenAnswer((_) async {});
    when(() => storage.delete(any())).thenThrow(const NetworkFailure());
    await sync.enqueueEdit(
      testSpot,
      [const RemotePhoto('https://storage/kept.jpg'), LocalPhoto(tinyPng)],
      removedPhotoUrls: ['https://storage/removed.jpg'],
    );

    // Même si la suppression de la photo échoue, la modification est faite.
    expect(await sync('uid-1'), 1);

    final updated =
        verify(() => spots.updateSpot(captureAny())).captured.single as Spot;
    expect(updated.photoUrls, [
      'https://storage/kept.jpg',
      'https://storage/new.jpg',
    ]);
    verify(() => storage.delete('https://storage/removed.jpg')).called(1);
    verifyNever(() => spots.createSpot(any()));
    expect(pending.all, isEmpty);
  });

  test('an edit made during a sync is not lost', () async {
    final update = Completer<void>();
    when(() => spots.updateSpot(any())).thenAnswer((_) => update.future);
    await sync.enqueueEdit(testSpot, const [], removedPhotoUrls: const []);

    final running = sync('uid-1');
    final secondEdit = sync.enqueueEdit(
      testSpot.copyWith(title: 'Second edit'),
      const [],
      removedPhotoUrls: const [],
    );
    update.complete();
    await Future.wait([running, secondEdit]);

    expect(pending.all.single.spot.title, 'Second edit');
  });

  test('two simultaneous syncs publish the spot only once', () async {
    final upload = Completer<String>();
    whenUpload().thenAnswer((_) => upload.future);
    await enqueue('a');

    final first = sync('uid-1');
    final second = sync.publish('a');
    upload.complete('https://storage/photo.jpg');
    await Future.wait([first, second]);

    expect(createdSpots(), hasLength(1));
  });
}
