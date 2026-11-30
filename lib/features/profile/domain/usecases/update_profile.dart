import '../profile_repository.dart';
import '../user_profile.dart';

/// Met à jour le profil en normalisant les champs texte.
class UpdateProfile {
  const UpdateProfile(this._profiles);

  static const int maxBioLength = 160;

  final ProfileRepository _profiles;

  Future<void> call(UserProfile profile) => _profiles.updateProfile(
        profile.copyWith(
          displayName: profile.displayName.trim(),
          bio: profile.bio.trim(),
        ),
      );
}
