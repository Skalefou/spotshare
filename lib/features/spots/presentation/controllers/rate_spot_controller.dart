import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/riverpod/ref_extensions.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../domain/review.dart';
import '../spot_providers.dart';

part 'rate_spot_controller.g.dart';

/// Publication de l'avis (note + commentaire facultatif) sur [spotId].
@riverpod
class RateSpotController extends _$RateSpotController {
  @override
  FutureOr<void> build(String spotId) {}

  /// Retourne `true` si l'avis est enregistré (la feuille se ferme).
  Future<bool> submit({required int rating, required String comment}) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      final author = await ref.readFuture(currentAuthorProvider.future);
      await ref.read(submitReviewProvider)(
        spotId,
        Review(
          authorId: author.uid,
          authorName: author.name,
          authorAvatarUrl: author.avatarUrl,
          rating: rating,
          comment: comment,
          createdAt: DateTime.now(),
        ),
      );
    });
    if (!ref.mounted) return false;
    state = result;
    return !result.hasError;
  }
}
