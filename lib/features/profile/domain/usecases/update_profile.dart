import '../avatar_change.dart';
import '../avatar_storage_repository.dart';
import '../profile_repository.dart';
import '../user_profile.dart';

/// Met à jour le profil : envoie d'abord la nouvelle photo éventuelle,
/// puis enregistre le profil avec les champs texte normalisés.
class UpdateProfile {
  const UpdateProfile(this._profiles, this._avatars);

  static const int maxBioLength = 160;

  final ProfileRepository _profiles;
  final AvatarStorageRepository _avatars;

  Future<void> call(
    UserProfile profile, {
    AvatarChange avatar = const KeepAvatar(),
  }) async {
    // L'ancienne photo n'est pas supprimée : les avis et commentaires déjà
    // publiés gardent une copie de son URL et continuent de l'afficher.
    final avatarUrl = switch (avatar) {
      KeepAvatar() => profile.avatarUrl,
      RemoveAvatar() => null,
      ReplaceAvatar(:final bytes, :final contentType) =>
        await _avatars.uploadAvatar(
          uid: profile.uid,
          bytes: bytes,
          contentType: contentType,
        ),
    };
    await _profiles.updateProfile(
      profile.copyWith(
        displayName: profile.displayName.trim(),
        bio: profile.bio.trim(),
        avatarUrl: avatarUrl,
      ),
    );
  }
}
