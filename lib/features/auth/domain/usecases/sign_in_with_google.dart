import '../../../profile/domain/profile_repository.dart';
import '../auth_repository.dart';
import '../auth_user.dart';

/// Connexion Google (OAuth). À la 1re connexion, le profil est créé
/// à partir du nom et de la photo du compte Google.
class SignInWithGoogle {
  const SignInWithGoogle(this._auth, this._profiles);

  final AuthRepository _auth;
  final ProfileRepository _profiles;

  Future<AuthUser> call() async {
    final user = await _auth.signInWithGoogle();
    await _profiles.ensureProfile(user);
    return user;
  }
}
