import '../../../auth/domain/auth_user.dart';
import '../profile_repository.dart';

/// Crée le profil s'il manque (ex. la création avait échoué hors-ligne).
class EnsureProfile {
  const EnsureProfile(this._profiles);

  final ProfileRepository _profiles;

  Future<void> call(AuthUser user) => _profiles.ensureProfile(user);
}
