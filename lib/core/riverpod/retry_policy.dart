import '../error/failure.dart';

/// Politique de relance automatique des providers en erreur.
///
/// Par défaut, Riverpod 3 relance TOUT provider en erreur. Mais une
/// permission refusée, une saisie invalide ou une localisation bloquée ne
/// se corrigent pas toutes seules : relancer ne fait que spammer le serveur
/// (et redemander une permission en boucle). On ne relance donc que les
/// erreurs réseau, avec un délai qui double à chaque tentative.
Duration? appRetryPolicy(int retryCount, Object error) {
  if (error is! NetworkFailure || retryCount >= 5) return null;
  return Duration(milliseconds: 500 * (1 << retryCount)); // 0,5 s → 8 s
}
