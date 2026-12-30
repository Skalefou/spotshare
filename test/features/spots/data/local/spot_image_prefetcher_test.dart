import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/data/local/spot_image_prefetcher.dart';

void main() {
  test('downloads each image only once', () async {
    final downloads = <String>[];
    final prefetcher = SpotImagePrefetcher((url) async => downloads.add(url));

    await prefetcher.prefetch(['a', 'b']);
    await prefetcher.prefetch(['a', 'b', 'c']);

    expect(downloads, ['a', 'b', 'c']);
  });

  test('a failed download is retried next time and blocks nothing', () async {
    var isOnline = false;
    final downloads = <String>[];
    final prefetcher = SpotImagePrefetcher((url) async {
      if (!isOnline) throw Exception('offline');
      downloads.add(url);
    });

    await prefetcher.prefetch(['a', 'b']);
    isOnline = true;
    await prefetcher.prefetch(['a', 'b']);

    expect(downloads, ['a', 'b']);
  });

  test('stops at the limit to save mobile data', () async {
    final downloads = <String>[];
    final prefetcher = SpotImagePrefetcher((url) async => downloads.add(url));

    await prefetcher.prefetch(List.generate(50, (i) => 'image-$i'));

    expect(downloads, hasLength(SpotImagePrefetcher.maxImages));
  });
}
