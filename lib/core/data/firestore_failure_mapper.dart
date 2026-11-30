import 'package:cloud_firestore/cloud_firestore.dart';

import '../error/failure.dart';

/// Convertit une erreur Firestore en [Failure] du domaine.
Failure mapFirestoreError(Object error) {
  if (error is Failure) return error;
  if (error is FirebaseException) {
    return switch (error.code) {
      'permission-denied' || 'unauthenticated' =>
        PermissionFailure(error.message),
      'unavailable' || 'deadline-exceeded' => NetworkFailure(error.message),
      _ => UnknownFailure('${error.code}: ${error.message}'),
    };
  }
  return UnknownFailure(error.toString());
}
