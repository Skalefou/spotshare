import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/social/data/social_data_providers.dart';
import 'package:spotshare/features/social/domain/comment.dart';
import 'package:spotshare/features/social/presentation/widgets/comments_sheet.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockCommentRepository comments;

  setUpAll(registerFallbacks);
  setUp(() {
    comments = MockCommentRepository();
    when(() => comments.addComment(any(), any())).thenAnswer((_) async {});
  });

  Future<void> pumpSheet(WidgetTester tester, List<Comment> existing) async {
    when(() => comments.watchComments(any()))
        .thenAnswer((_) => Stream.value(existing));
    await tester.pumpApp(
      Material(
        child: CommentsSheet(
          spotId: 'spot-1',
          scrollController: ScrollController(),
        ),
      ),
      overrides: [
        commentRepositoryProvider.overrideWithValue(comments),
        authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        currentProfileProvider.overrideWith(
          (ref) => Stream.value(testProfile),
        ),
      ],
    );
    await tester.pumpAndSettle();
  }

  testWidgets('lists the comments', (tester) async {
    await pumpSheet(tester, [testComment(text: 'Génial')]);
    expect(find.text('Génial'), findsOneWidget);
    expect(find.text('Grace'), findsOneWidget);
  });

  testWidgets('shows an empty state', (tester) async {
    await pumpSheet(tester, const []);
    expect(
      find.text('No comments yet. Start the conversation!'),
      findsOneWidget,
    );
  });

  testWidgets('sends a comment and clears the field', (tester) async {
    await pumpSheet(tester, const []);

    await tester.enterText(find.byType(TextField), 'Je confirme !');
    await tester.tap(find.byTooltip('Send'));
    await tester.pumpAndSettle();

    final sent = verify(() => comments.addComment('spot-1', captureAny()))
        .captured
        .single as Comment;
    expect(sent.text, 'Je confirme !');
    expect(sent.authorName, 'Ada');
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.controller!.text, isEmpty);
  });

  testWidgets('ignores an empty comment', (tester) async {
    await pumpSheet(tester, const []);
    await tester.tap(find.byTooltip('Send'));
    await tester.pump();
    verifyNever(() => comments.addComment(any(), any()));
  });
}
