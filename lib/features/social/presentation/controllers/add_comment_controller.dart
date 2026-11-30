import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/riverpod/ref_extensions.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../domain/comment.dart';
import '../social_providers.dart';

part 'add_comment_controller.g.dart';

/// Envoi d'un commentaire sur le spot [spotId].
@riverpod
class AddCommentController extends _$AddCommentController {
  @override
  FutureOr<void> build(String spotId) {}

  /// Retourne `true` si le commentaire est parti (le champ est vidé).
  Future<bool> send(String text) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final author = await ref.readFuture(currentAuthorProvider.future);
      await ref.read(addCommentProvider)(
        spotId,
        Comment(
          id: '', // attribué par Firestore
          authorId: author.uid,
          authorName: author.name,
          authorAvatarUrl: author.avatarUrl,
          text: text,
          createdAt: DateTime.now(),
        ),
      );
    });
    if (!ref.mounted) return false;
    state = result;
    return !result.hasError;
  }
}
