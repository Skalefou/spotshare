import '../../../profile/domain/profile_repository.dart';
import '../auth_repository.dart';
import '../auth_user.dart';

/// Inscription : crée le compte Firebase Auth PUIS le profil Firestore.
///
/// C'est un bon exemple de l'intérêt d'un use case : il orchestre deux
/// repositories, et l'UI n'a pas à connaître cet enchaînement.
class SignUpWithEmail {
  const SignUpWithEmail(this._auth, this._profiles);

  final AuthRepository _auth;
  final ProfileRepository _profiles;

  Future<AuthUser> call({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final user = await _auth.signUpWithEmail(
      displayName: displayName.trim(),
      email: email.trim(),
      password: password,
    );
    await _profiles.ensureProfile(user);
    return user;
  }
}
