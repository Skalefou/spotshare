import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/social/domain/comment.dart';
import 'package:spotshare/features/social/domain/comment_validators.dart';
import 'package:spotshare/features/social/domain/spot_links.dart';
import 'package:spotshare/features/social/domain/usecases/add_comment.dart';
import 'package:spotshare/features/social/domain/usecases/share_spot.dart';
import 'package:spotshare/features/social/domain/usecases/toggle_favorite.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/domain/usecases/submit_review.dart';

import '../../../helpers/fakes.dart';

void main() {
  setUpAll(registerFallbacks);

  group('ToggleFavorite', () {
    late MockFavoriteRepository favorites;
    setUp(() {
      favorites = MockFavoriteRepository();
      when(() => favorites.addFavorite(any(), any())).thenAnswer((_) async {});
      when(() => favorites.removeFavorite(any(), any()))
          .thenAnswer((_) async {});
    });

    test('adds a spot that is not a favorite yet', () async {
      await ToggleFavorite(favorites)(uid: 'u', spotId: 's', isFavorite: false);
      verify(() => favorites.addFavorite('u', 's')).called(1);
      verifyNever(() => favorites.removeFavorite(any(), any()));
    });

    test('removes a spot that is already a favorite', () async {
      await ToggleFavorite(favorites)(uid: 'u', spotId: 's', isFavorite: true);
      verify(() => favorites.removeFavorite('u', 's')).called(1);
    });
  });

  group('AddComment', () {
    late MockCommentRepository comments;
    setUp(() {
      comments = MockCommentRepository();
      when(() => comments.addComment(any(), any())).thenAnswer((_) async {});
    });

    test('trims the text before saving', () async {
      await AddComment(comments)('s1', testComment(text: '  Hello  '));
      final saved =
          verify(() => comments.addComment('s1', captureAny())).captured.single;
      expect((saved as Comment).text, 'Hello');
    });

    test('rejects an empty comment', () {
      expect(
        () => AddComment(comments)('s1', testComment(text: '   ')),
        throwsArgumentError,
      );
      verifyNever(() => comments.addComment(any(), any()));
    });
  });

  test('CommentValidators limits the length', () {
    expect(CommentValidators.text('a' * 501), CommentError.tooLong);
    expect(CommentValidators.text('ok'), isNull);
  });

  group('SubmitReview', () {
    late MockSpotRepository spots;
    setUp(() {
      spots = MockSpotRepository();
      when(() => spots.submitReview(any(), any())).thenAnswer((_) async {});
    });

    test('trims the comment', () async {
      await SubmitReview(spots)('s1', testReview(comment: ' Top '));
      final saved =
          verify(() => spots.submitReview('s1', captureAny())).captured.single
              as Review;
      expect(saved.comment, 'Top');
    });

    test('rejects a comment that is too long', () {
      expect(
        () => SubmitReview(spots)('s1', testReview(comment: 'a' * 501)),
        throwsArgumentError,
      );
    });
  });

  group('SpotLinks', () {
    test('builds the public https link of a spot', () {
      expect(
        SpotLinks.web('abc').toString(),
        'https://spotshare-a403d.web.app/spot/abc',
      );
    });

    test('builds the custom scheme link whose path is the app route', () {
      final link = SpotLinks.app('abc');
      expect(link.toString(), 'spotshare://app/spot/abc');
      // go_router ne garde que le chemin : c'est la route de la fiche.
      expect(link.path, '/spot/abc');
    });
  });

  group('ShareSpot', () {
    test('shares a message containing the spot link', () async {
      final service = MockShareService();
      when(
        () => service.shareText(
          any(),
          subject: any(named: 'subject'),
          origin: any(named: 'origin'),
        ),
      ).thenAnswer((_) async {});

      await ShareSpot(service)(
        spot: testSpot,
        message: (link) => 'Regarde $link',
      );

      verify(
        () => service.shareText(
          'Regarde https://spotshare-a403d.web.app/spot/${testSpot.id}',
          subject: testSpot.title,
        ),
      ).called(1);
    });
  });
}
