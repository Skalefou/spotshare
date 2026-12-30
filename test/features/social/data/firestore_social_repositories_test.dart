import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/social/data/firestore_social_repositories.dart';
import 'package:spotshare/features/spots/data/local/spot_local_data_source.dart';
import 'package:spotshare/features/spots/data/spot_remote_data_source.dart';
import 'package:spotshare/features/spots/data/spot_repository_impl.dart';

import '../../../helpers/fakes.dart';

import '../../../helpers/test_database.dart';

void main() {
  late FakeFirebaseFirestore firestore;

  setUp(() => firestore = FakeFirebaseFirestore());

  test('favorites can be added, watched and removed', () async {
    final repository = FirestoreFavoriteRepository(firestore);

    await repository.addFavorite('u1', 'spot-a');
    await repository.addFavorite('u1', 'spot-b');
    expect(await repository.watchFavoriteSpotIds('u1').first, {
      'spot-a',
      'spot-b',
    });

    await repository.removeFavorite('u1', 'spot-a');
    expect(await repository.watchFavoriteSpotIds('u1').first, {'spot-b'});
    // Les favoris d'un autre utilisateur ne sont pas mélangés.
    expect(await repository.watchFavoriteSpotIds('u2').first, isEmpty);
  });

  test('comments are stored with their author', () async {
    final repository = FirestoreCommentRepository(firestore);

    await repository.addComment('s1', testComment(text: 'Premier'));

    final comments = await repository.watchComments('s1').first;
    expect(comments.single.text, 'Premier');
    expect(comments.single.authorId, 'uid-2');
    expect(comments.single.id, isNotEmpty);
  });

  test('a review is keyed by its author and can be replaced', () async {
    final repository = SpotRepositoryImpl(
      SpotRemoteDataSource(firestore),
      SpotLocalDataSource(createTestDatabase()),
    );

    await repository.submitReview('s1', testReview(authorId: 'u1'));
    await repository.submitReview(
      's1',
      testReview(authorId: 'u1', rating: 2, comment: 'Bof'),
    );

    final mine = await repository.watchUserReview('s1', 'u1').first;
    expect(mine?.rating, 2);
    expect(mine?.comment, 'Bof');
    expect(await repository.watchReviews('s1').first, hasLength(1));
  });
}
