import '../l10n/l10n.dart';
import 'failure.dart';

/// Traduit une erreur en message lisible par l'utilisateur (FR/EN).
///
/// Accepte `Object` car `AsyncValue.error` est typé `Object`. Une erreur qui
/// n'est pas un [Failure] est forcément imprévue → message générique.
String failureMessage(Object error, AppLocalizations l10n) => switch (error) {
      NetworkFailure() => l10n.errorNetwork,
      _ => l10n.errorGeneric,
    };
