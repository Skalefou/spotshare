/// Erreurs « métier » remontées par les repositories vers la présentation.
///
/// Les couches data convertissent les exceptions techniques (Firebase, réseau,
/// base locale…) en [Failure]. Ainsi le domaine et l'UI ne dépendent jamais
/// d'une exception propre à une librairie. La classe est `sealed` : un
/// `switch` sur un [Failure] oblige à traiter tous les cas (vérifié à la
/// compilation).
sealed class Failure implements Exception {
  const Failure([this.debugMessage]);

  /// Message technique destiné aux logs, jamais affiché tel quel.
  final String? debugMessage;

  @override
  String toString() => '$runtimeType(${debugMessage ?? ''})';
}

/// Pas de réseau ou serveur injoignable.
final class NetworkFailure extends Failure {
  const NetworkFailure([super.debugMessage]);
}

/// Accès refusé (règles Firestore, utilisateur non connecté…).
final class PermissionFailure extends Failure {
  const PermissionFailure([super.debugMessage]);
}

/// Erreur d'authentification, détaillée par [AuthFailureReason].
final class AuthFailure extends Failure {
  const AuthFailure(this.reason, [super.debugMessage]);

  final AuthFailureReason reason;
}

enum AuthFailureReason {
  invalidCredentials,
  emailAlreadyInUse,
  weakPassword,
  invalidEmail,
  userDisabled,
  tooManyRequests,
  cancelled,
  unknown,
}

/// Géolocalisation impossible.
final class LocationFailure extends Failure {
  const LocationFailure(this.reason, [super.debugMessage]);

  final LocationFailureReason reason;
}

enum LocationFailureReason { serviceDisabled, permissionDenied, deniedForever }

/// Données saisies invalides (vérifiées aussi côté domaine, pas
/// seulement dans le formulaire).
final class ValidationFailure extends Failure {
  const ValidationFailure([super.debugMessage]);
}

/// Toute autre erreur imprévue.
final class UnknownFailure extends Failure {
  const UnknownFailure([super.debugMessage]);
}
