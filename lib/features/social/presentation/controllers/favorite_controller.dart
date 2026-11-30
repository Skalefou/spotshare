import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/auth_providers.dart';
import '../social_providers.dart';

part 'favorite_controller.g.dart';

/// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
/// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
/// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.
@riverpod
class FavoriteController extends _$FavoriteController {
  @override
  FutureOr<void> build(String spotId) {}

  Future<void> toggle() async {
    final uid = ref.read(authStateProvider).value?.uid;
    if (uid == null) return;
    final isFavorite = ref.read(isFavoriteProvider(spotId));
    final result = await AsyncValue.guard(
      () => ref.read(toggleFavoriteProvider)(
        uid: uid,
        spotId: spotId,
        isFavorite: isFavorite,
      ),
    );
    if (ref.mounted) state = result;
  }
}
