import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/error/failure.dart';

/// Convertit les exceptions Firebase Auth / Google Sign-In en [Failure].
///
/// Codes Firebase : https://firebase.google.com/docs/auth/admin/errors
Failure mapAuthError(Object error) {
  return switch (error) {
    Failure() => error,
    FirebaseAuthException(code: 'network-request-failed') =>
      NetworkFailure(error.message),
    FirebaseAuthException(:final code) => AuthFailure(
        _reasonFor(code),
        '$code: ${error.message}',
      ),
    GoogleSignInException(code: GoogleSignInExceptionCode.canceled) =>
      const AuthFailure(AuthFailureReason.cancelled),
    GoogleSignInException(:final code) =>
      AuthFailure(AuthFailureReason.unknown, code.name),
    _ => UnknownFailure(error.toString()),
  };
}

AuthFailureReason _reasonFor(String code) => switch (code) {
      // Les SDK récents renvoient « invalid-credential » sans préciser si
      // c'est l'e-mail ou le mot de passe (protection contre l'énumération).
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' =>
        AuthFailureReason.invalidCredentials,
      'email-already-in-use' => AuthFailureReason.emailAlreadyInUse,
      'weak-password' => AuthFailureReason.weakPassword,
      'invalid-email' => AuthFailureReason.invalidEmail,
      'user-disabled' => AuthFailureReason.userDisabled,
      'too-many-requests' => AuthFailureReason.tooManyRequests,
      _ => AuthFailureReason.unknown,
    };
