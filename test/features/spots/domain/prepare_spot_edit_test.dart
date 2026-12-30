import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/domain/usecases/prepare_spot_edit.dart';

import '../../../helpers/fakes.dart';

void main() {
  late FakePendingSpotRepository pending;
  late PrepareSpotEdit prepare;

  setUp(() {
    pending = FakePendingSpotRepository();
    prepare = PrepareSpotEdit(pending);
  });

  test('starts from the published spot', () async {
    final edit = await prepare(testSpot);

    expect(edit.spot, testSpot);
    expect(edit.photos.map((p) => (p as RemotePhoto).url), testSpot.photoUrls);
  });

  test('resumes the edit that is still waiting', () async {
    await pending.add(
      testSpot.copyWith(title: 'First edit', photoUrls: const []),
      [const RemotePhoto('https://example.com/1.jpg'), LocalPhoto(tinyPng)],
      isEdit: true,
    );

    final edit = await prepare(testSpot);

    expect(edit.spot.title, 'First edit');
    // Référence pour savoir quelles photos ont été retirées.
    expect(edit.spot.photoUrls, testSpot.photoUrls);
    expect(edit.photos.first, isA<RemotePhoto>());
    expect((edit.photos.last as LocalPhoto).bytes, tinyPng);
  });
}
