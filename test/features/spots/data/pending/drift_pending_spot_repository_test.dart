import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/database/app_database.dart';
import 'package:spotshare/features/spots/data/pending/drift_pending_spot_repository.dart';
import 'package:spotshare/features/spots/data/pending/pending_photo_files.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';

import '../../../../helpers/fakes.dart';
import '../../../../helpers/test_database.dart';

void main() {
  late DriftPendingSpotRepository repository;

  setUp(() async {
    final root = await Directory.systemTemp.createTemp('pending_spots_test');
    addTearDown(() => root.delete(recursive: true));
    repository = DriftPendingSpotRepository(
      createTestDatabase(),
      PendingPhotoFiles(() async => root),
    );
  });

  // Un spot pas encore publié n'a ni URL de photo, ni note.
  Spot spot(String id, {String authorId = 'uid-1', int day = 1}) =>
      testSpot.copyWith(
        id: id,
        authorId: authorId,
        createdAt: DateTime(2026, 12, day),
        photoUrls: const [],
        ratingSum: 0,
        ratingCount: 0,
      );

  test('stores the spot and its photos, in order', () async {
    await repository.add(spot('a'), [
      LocalPhoto(tinyPng),
      LocalPhoto(tinyPng, contentType: 'image/png'),
    ]);

    final pending = (await repository.getPending('uid-1')).single;

    expect(pending.spot, spot('a'));
    expect(pending.status, PendingSpotStatus.waiting);
    expect(pending.photos.map((p) => p.contentType), [
      'image/jpeg',
      'image/png',
    ]);
    expect(await repository.readPhoto(pending.photos.first), tinyPng);
  });

  test('lists only the spots of the given author, oldest first', () async {
    await repository.add(spot('recent', day: 2), const []);
    await repository.add(spot('old'), const []);
    await repository.add(spot('other', authorId: 'uid-2'), const []);

    final pending = await repository.getPending('uid-1');

    expect(pending.map((p) => p.spot.id), ['old', 'recent']);
  });

  test('remembers which photos are already uploaded', () async {
    await repository.add(spot('a'), [LocalPhoto(tinyPng), LocalPhoto(tinyPng)]);
    final photos = (await repository.find('a'))!.photos;

    await repository.markPhotoUploaded(photos.first, 'https://storage/0.jpg');

    final updated = (await repository.find('a'))!.photos;
    expect(updated.map((p) => p.uploadedUrl), ['https://storage/0.jpg', null]);
  });

  test('watchPending follows status changes and removals', () async {
    final statuses = repository
        .watchPending('uid-1')
        .map((pending) => [for (final p in pending) p.status]);
    final expectation = expectLater(
      statuses,
      emitsInOrder([
        isEmpty,
        [PendingSpotStatus.waiting],
        [PendingSpotStatus.failed],
        isEmpty,
      ]),
    );

    await pumpEventQueue();
    await repository.add(spot('a'), const []);
    await pumpEventQueue();
    await repository.setStatus('a', PendingSpotStatus.failed);
    await pumpEventQueue();
    await repository.remove('a');
    await expectation;
  });

  test('remove also deletes the photo files', () async {
    await repository.add(spot('a'), [LocalPhoto(tinyPng)]);
    final path = (await repository.find('a'))!.photos.single.filePath;

    await repository.remove('a');

    expect(await repository.find('a'), isNull);
    expect(await File(path!).exists(), isFalse);
  });

  test('refresh shows what the background task published', () async {
    final folder = await Directory.systemTemp.createTemp('shared_database');
    addTearDown(() => folder.delete(recursive: true));
    // Deux connexions au même fichier : l'application et la tâche de fond.
    // C'est voulu, donc pas d'avertissement de Drift.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    addTearDown(
      () => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false,
    );
    DriftPendingSpotRepository connect() {
      final database = AppDatabase(
        NativeDatabase(File('${folder.path}/spotshare.sqlite')),
      );
      addTearDown(database.close);
      return DriftPendingSpotRepository(
        database,
        PendingPhotoFiles(() async => folder),
      );
    }

    final app = connect();
    final background = connect();
    await app.add(spot('a'), const []);
    final counts = <int>[];
    final subscription = app
        .watchPending('uid-1')
        .listen((pending) => counts.add(pending.length));
    addTearDown(subscription.cancel);
    await pumpEventQueue();

    await background.remove('a');
    await pumpEventQueue();
    expect(counts, [1]); // l'application ne l'a pas vu

    app.refresh();
    await pumpEventQueue();
    expect(counts, [1, 0]);
  });

  test('an edit keeps online photos and the ones to delete', () async {
    await repository.add(
      spot('a'),
      [const RemotePhoto('https://storage/1.jpg'), LocalPhoto(tinyPng)],
      isEdit: true,
      removedPhotoUrls: ['https://storage/2.jpg'],
    );

    final pending = (await repository.find('a'))!;

    expect(pending.isEdit, isTrue);
    expect(pending.removedPhotoUrls, ['https://storage/2.jpg']);
    expect(pending.photos.first.uploadedUrl, 'https://storage/1.jpg');
    expect(pending.photos.first.filePath, isNull);
    expect(await repository.readPhoto(pending.photos.last), tinyPng);
  });

  test('a second edit replaces the first one', () async {
    await repository.add(spot('a'), [
      LocalPhoto(tinyPng),
      LocalPhoto(tinyPng),
    ], isEdit: true);
    await repository.setStatus('a', PendingSpotStatus.failed);

    await repository.add(spot('a').copyWith(title: 'Second'), [
      LocalPhoto(tinyPng),
    ], isEdit: true);

    final pending = (await repository.getPending('uid-1')).single;
    expect(pending.spot.title, 'Second');
    expect(pending.photos, hasLength(1));
    expect(pending.status, PendingSpotStatus.waiting);
  });
}
