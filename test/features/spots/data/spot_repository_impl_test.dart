import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/spots/data/local/spot_local_data_source.dart';
import 'package:spotshare/features/spots/data/spot_remote_data_source.dart';
import 'package:spotshare/features/spots/data/spot_repository_impl.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';

import '../../../helpers/test_database.dart';

void main() {
  late FakeFirebaseFirestore firestore;
  late SpotRepositoryImpl repository;

  setUp(() {
    firestore = FakeFirebaseFirestore();
    repository = SpotRepositoryImpl(
      SpotRemoteDataSource(firestore),
      SpotLocalDataSource(createTestDatabase()),
    );
  });

  Map<String, Object?> spotData({
    String title = 'Belvédère',
    String category = 'viewpoint',
    DateTime? createdAt,
    String authorId = 'u1',
  }) => {
    'title': title,
    'description': 'Vue sur Paris',
    'category': category,
    'address': 'Parc de Belleville',
    'location': const GeoPoint(48.87, 2.38),
    'photoUrls': ['https://example.com/a.jpg'],
    'tags': ['gratuit'],
    'authorId': authorId,
    'authorName': 'Ada',
    'ratingSum': 8,
    'ratingCount': 2,
    'createdAt': Timestamp.fromDate(createdAt ?? DateTime(2026, 11, 1)),
  };

  test('watchSpot maps every Firestore field to the entity', () async {
    await firestore.collection('spots').doc('s1').set(spotData());

    final spot = await repository.watchSpot('s1').first;

    expect(spot?.title, 'Belvédère');
    expect(spot?.category, SpotCategory.viewpoint);
    expect(spot?.position.latitude, 48.87);
    expect(spot?.photoUrls, ['https://example.com/a.jpg']);
    expect(spot?.tags, ['gratuit']);
    expect(spot?.averageRating, 4);
    expect(spot?.createdAt, DateTime(2026, 11, 1));
  });

  test('watchSpot emits null for a missing spot', () async {
    expect(await repository.watchSpot('missing').first, isNull);
  });

  test('watchSpotsByAuthor returns only their spots, newest first', () async {
    final spots = firestore.collection('spots');
    await spots.doc('old').set(spotData(title: 'Old'));
    await spots.doc('other').set(spotData(title: 'Other', authorId: 'u2'));
    await spots
        .doc('new')
        .set(spotData(title: 'New', createdAt: DateTime(2026, 11, 20)));

    final result = await repository.watchSpotsByAuthor('u1').first;

    expect(result.map((s) => s.title), ['New', 'Old']);
  });

  test('watchRecentSpots sorts by date and skips invalid documents', () async {
    final spots = firestore.collection('spots');
    await spots.doc('old').set(spotData(title: 'Old'));
    await spots
        .doc('new')
        .set(spotData(title: 'New', createdAt: DateTime(2026, 11, 20)));
    await spots.doc('bad').set(spotData(title: 'Bad', category: 'casino'));

    final result = await repository.watchRecentSpots().first;

    expect(result.map((s) => s.title), ['New', 'Old']);
  });

  test('watchReviews maps reviews and ignores invalid ratings', () async {
    final reviews = firestore
        .collection('spots')
        .doc('s1')
        .collection('reviews');
    await reviews.doc('u1').set({
      'authorName': 'Ada',
      'rating': 5,
      'comment': 'Superbe',
      'createdAt': Timestamp.fromDate(DateTime(2026, 11, 2)),
    });
    await reviews.doc('u2').set({
      'authorName': 'Bob',
      'rating': 42,
      'comment': '',
      'createdAt': Timestamp.fromDate(DateTime(2026, 11, 3)),
    });

    final result = await repository.watchReviews('s1').first;

    expect(result, hasLength(1));
    expect(result.single.authorId, 'u1');
    expect(result.single.comment, 'Superbe');
  });
}
