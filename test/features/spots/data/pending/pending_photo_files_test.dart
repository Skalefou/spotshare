import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/data/pending/pending_photo_files.dart';

import '../../../../helpers/fakes.dart';

void main() {
  late Directory root;
  late PendingPhotoFiles files;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('pending_photos_test');
    addTearDown(() => root.delete(recursive: true));
    files = PendingPhotoFiles(() async => root);
  });

  Future<String> write(String spotId, {String contentType = 'image/jpeg'}) =>
      files.write(
        spotId: spotId,
        position: 0,
        bytes: tinyPng,
        contentType: contentType,
      );

  test('writes the photo and returns a path relative to the root', () async {
    final fileName = await write('spot-1', contentType: 'image/png');

    expect(fileName, 'spot-1/0.png');
    expect(await File(await files.pathOf(fileName)).readAsBytes(), tinyPng);
  });

  test('deleteAll only removes the photos of the given spot', () async {
    final deleted = await write('spot-1');
    final kept = await write('spot-2');

    await files.deleteAll('spot-1');

    expect(await File(await files.pathOf(deleted)).exists(), isFalse);
    expect(await File(await files.pathOf(kept)).exists(), isTrue);
  });

  test('deleteAll accepts a spot without photos', () async {
    await expectLater(files.deleteAll('unknown'), completes);
  });
}
