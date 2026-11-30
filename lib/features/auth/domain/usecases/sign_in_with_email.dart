import '../auth_repository.dart';
import '../auth_user.dart';

/// Connexion e-mail + mot de passe.
class SignInWithEmail {
  const SignInWithEmail(this._auth);

  final AuthRepository _auth;

  Future<AuthUser> call({required String email, required String password}) =>
      _auth.signInWithEmail(email: email.trim(), password: password);
}
