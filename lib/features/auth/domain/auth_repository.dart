import 'auth_user.dart';

/// Contrat d'authentification. L'implémentation (Firebase) est dans `data/`.
///
/// Toutes les méthodes lèvent un `AuthFailure` (voir core/error) en cas
/// d'échec, jamais une exception Firebase.
abstract interface class AuthRepository {
  /// Émet l'utilisateur connecté, ou `null` après déconnexion.
  /// Firebase restaure la session (jeton persisté) au démarrage.
  Stream<AuthUser?> authStateChanges();

  AuthUser? get currentUser;

  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  });

  Future<AuthUser> signUpWithEmail({
    required String displayName,
    required String email,
    required String password,
  });

  Future<AuthUser> signInWithGoogle();

  Future<void> signOut();
}
