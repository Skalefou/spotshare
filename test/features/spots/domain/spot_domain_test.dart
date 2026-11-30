import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/spot_repository.dart';
import 'package:spotshare/features/spots/domain/usecases/watch_spot_reviews.dart';

import '../../../helpers/fakes.dart';

class MockSpotRepository extends Mock implements SpotRepository {}

void main() {
  group('Spot', () {
    test('averageRating divides the sum by the count', () {
      expect(testSpot.averageRating, 4.5);
    });

    test('averageRating is 0 without reviews', () {
      expect(testSpot.copyWith(ratingSum: 0, ratingCount: 0).averageRating, 0);
    });

    test('coverUrl is the first photo, or null', () {
      expect(testSpot.coverUrl, 'https://example.com/1.jpg');
      expect(testSpot.copyWith(photoUrls: []).coverUrl, isNull);
    });
  });

  test('GeoPosition rejects out-of-range coordinates', () {
    expect(
      () => GeoPosition(latitude: 91, longitude: 0),
      throwsA(isA<AssertionError>()),
    );
  });

  test('WatchSpotReviews lists reviews with a comment first', () async {
    final repository = MockSpotRepository();
    final ratingOnly = testReview(authorId: 'a', comment: '');
    final withComment = testReview(authorId: 'b', comment: 'Top');
    when(() => repository.watchReviews('spot-1'))
        .thenAnswer((_) => Stream.value([ratingOnly, withComment]));

    final reviews = await WatchSpotReviews(repository)('spot-1').first;

    expect(reviews, [withComment, ratingOnly]);
  });
}
