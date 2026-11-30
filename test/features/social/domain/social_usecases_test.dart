import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/social/domain/comment.dart';
import 'package:spotshare/features/social/domain/comment_validators.dart';
import 'package:spotshare/features/social/domain/usecases/add_comment.dart';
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
}
