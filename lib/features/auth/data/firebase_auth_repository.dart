import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/error/failure.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_user.dart';
import 'auth_failure_mapper.dart';

/// Implémentation Firebase de [AuthRepository].
///
/// Ici le SDK Firebase Auth joue directement le rôle de « data source » :
/// il gère déjà le réseau et la persistance du jeton (JWT rafraîchi
/// automatiquement). Ajouter une classe intermédiaire n'apporterait rien.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth, this._googleSignIn);

  final fb.FirebaseAuth _auth;
  final GoogleSignIn _googleSignIn;

  /// google_sign_in v7 doit être initialisé une seule fois avant usage.
  /// L'identifiant client est lu dans google-services.json (Android) ou
  /// Info.plist (iOS).
  Future<void>? _googleInit;
  Future<void> _ensureGoogleInit() =>
      _googleInit ??= _googleSignIn.initialize();

  @override
  Stream<AuthUser?> authStateChanges() =>
      _auth.authStateChanges().map((user) => user?.toDomain());

  @override
  AuthUser? get currentUser => _auth.currentUser?.toDomain();

  @override
  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final credential = await _auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        return credential.user!.toDomain();
      });

  @override
  Future<AuthUser> signUpWithEmail({
    required String displayName,
    required String email,
    required String password,
  }) =>
      _guard(() async {
        final credential = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        final user = credential.user!;
        await user.updateDisplayName(displayName);
        // L'objet `user` n'est pas mis à jour localement : on complète.
        return user.toDomain().copyWith(displayName: displayName);
      });

  @override
  Future<AuthUser> signInWithGoogle() => _guard(() async {
        await _ensureGoogleInit();
        // Ouvre la feuille de choix de compte Google (Credential Manager).
        final account = await _googleSignIn.authenticate();
        // Le jeton d'identité Google est échangé contre une session Firebase.
        final credential = fb.GoogleAuthProvider.credential(
          idToken: account.authentication.idToken,
        );
        final result = await _auth.signInWithCredential(credential);
        return result.user!.toDomain();
      });

  @override
  Future<void> signOut() => _guard(() async {
        await _auth.signOut();
        await _ensureGoogleInit();
        await _googleSignIn.signOut();
      });

  /// Exécute [action] et convertit toute exception en [Failure].
  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (error) {
      throw mapAuthError(error);
    }
  }
}

extension on fb.User {
  AuthUser toDomain() => AuthUser(
        uid: uid,
        email: email ?? '',
        displayName: displayName,
        photoUrl: photoURL,
      );
}
