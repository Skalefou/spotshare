import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/user_profile.dart';
import '../profile_providers.dart';

part 'edit_profile_controller.g.dart';

/// Enregistrement du profil. `AsyncData` au repos, `AsyncLoading` pendant
/// l'envoi, `AsyncError` en cas d'échec.
@riverpod
class EditProfileController extends _$EditProfileController {
  @override
  FutureOr<void> build() {}

  /// Retourne `true` si l'enregistrement a réussi (l'écran se ferme alors).
  Future<bool> save(UserProfile profile) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => ref.read(updateProfileProvider)(profile),
    );
    if (!ref.mounted) return false;
    state = result;
    return !result.hasError;
  }
}
