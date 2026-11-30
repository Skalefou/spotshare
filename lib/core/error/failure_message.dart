import '../l10n/l10n.dart';
import 'failure.dart';

/// Traduit une erreur en message lisible par l'utilisateur (FR/EN).
///
/// Accepte `Object` car `AsyncValue.error` est typé `Object`. Une erreur qui
/// n'est pas un [Failure] est forcément imprévue → message générique.
String failureMessage(Object error, AppLocalizations l10n) => switch (error) {
      NetworkFailure() => l10n.errorNetwork,
      PermissionFailure() => l10n.errorPermission,
      AuthFailure(:final reason) => _authMessage(reason, l10n),
      LocationFailure(:final reason) => switch (reason) {
          LocationFailureReason.serviceDisabled => l10n.locationServiceDisabled,
          LocationFailureReason.permissionDenied =>
            l10n.locationPermissionDenied,
          LocationFailureReason.deniedForever => l10n.locationDeniedForever,
        },
      _ => l10n.errorGeneric,
    };

String _authMessage(AuthFailureReason reason, AppLocalizations l10n) =>
    switch (reason) {
      AuthFailureReason.invalidCredentials => l10n.authInvalidCredentials,
      AuthFailureReason.emailAlreadyInUse => l10n.authEmailInUse,
      AuthFailureReason.weakPassword => l10n.authWeakPassword,
      AuthFailureReason.invalidEmail => l10n.emailInvalid,
      AuthFailureReason.userDisabled => l10n.authUserDisabled,
      AuthFailureReason.tooManyRequests => l10n.authTooManyRequests,
      AuthFailureReason.cancelled ||
      AuthFailureReason.unknown =>
        l10n.errorGeneric,
    };
