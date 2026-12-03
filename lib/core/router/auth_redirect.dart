import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/domain/auth_user.dart';
import 'app_routes.dart';

/// Décide où rediriger l'utilisateur selon son état de connexion.
/// Retourne `null` pour « rester sur la page demandée ».
///
/// La page demandée (ex. un deep link `/spot/abc`) est mémorisée dans le
/// paramètre `from` de l'écran de démarrage puis de connexion : une fois
/// connecté, l'utilisateur y est renvoyé au lieu d'atterrir sur le feed.
///
/// Fonction pure (pas de BuildContext) : facile à tester unitairement.
String? authRedirect({
  required AsyncValue<AuthUser?> authState,
  required Uri uri,
}) {
  final path = uri.path;
  final isOnAuthPage = path == AppRoutes.signIn || path == AppRoutes.signUp;
  final isOnEntryPage = isOnAuthPage || path == AppRoutes.splash;
  final from = isOnEntryPage ? _safeFrom(uri) : _pathAndQuery(uri);

  // Session pas encore restaurée → écran de démarrage.
  if (authState.isLoading && !authState.hasValue) {
    return path == AppRoutes.splash ? null : _withFrom(AppRoutes.splash, from);
  }

  final isSignedIn = authState.value != null;
  if (!isSignedIn) return isOnAuthPage ? null : _withFrom(AppRoutes.signIn, from);
  if (isOnEntryPage) return from ?? AppRoutes.feed;
  return null;
}

String _pathAndQuery(Uri uri) =>
    Uri(path: uri.path, query: uri.hasQuery ? uri.query : null).toString();

/// N'accepte que des chemins internes (`/...`) : un `from` forgé ne peut
/// pas envoyer ailleurs que dans l'app.
String? _safeFrom(Uri uri) {
  final from = uri.queryParameters['from'];
  final isInternal = from != null && from.startsWith('/') && !from.startsWith('//');
  return isInternal ? from : null;
}

/// Inutile de mémoriser le feed : c'est déjà la destination par défaut.
String _withFrom(String path, String? from) =>
    from == null || from == AppRoutes.feed
        ? path
        : Uri(path: path, queryParameters: {'from': from}).toString();
