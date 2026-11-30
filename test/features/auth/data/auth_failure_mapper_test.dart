import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/data/auth_failure_mapper.dart';

void main() {
  AuthFailureReason? reasonOf(Failure failure) =>
      failure is AuthFailure ? failure.reason : null;

  test('maps Firebase codes to failure reasons', () {
    final cases = {
      'invalid-credential': AuthFailureReason.invalidCredentials,
      'wrong-password': AuthFailureReason.invalidCredentials,
      'email-already-in-use': AuthFailureReason.emailAlreadyInUse,
      'weak-password': AuthFailureReason.weakPassword,
      'too-many-requests': AuthFailureReason.tooManyRequests,
      'something-new': AuthFailureReason.unknown,
    };
    cases.forEach((code, reason) {
      final failure = mapAuthError(FirebaseAuthException(code: code));
      expect(reasonOf(failure), reason, reason: code);
    });
  });

  test('network errors become NetworkFailure', () {
    expect(
      mapAuthError(FirebaseAuthException(code: 'network-request-failed')),
      isA<NetworkFailure>(),
    );
  });

  test('Google cancellation becomes a cancelled AuthFailure', () {
    final failure = mapAuthError(
      const GoogleSignInException(code: GoogleSignInExceptionCode.canceled),
    );
    expect(reasonOf(failure), AuthFailureReason.cancelled);
  });

  test('keeps existing failures and wraps unknown errors', () {
    const network = NetworkFailure();
    expect(mapAuthError(network), same(network));
    expect(mapAuthError(StateError('boom')), isA<UnknownFailure>());
  });
}
