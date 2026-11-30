import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/domain/auth_user.dart';
import 'app_routes.dart';

/// Décide où rediriger l'utilisateur selon son état de connexion.
/// Retourne `null` pour « rester sur la page demandée ».
///
/// Fonction pure (pas de BuildContext) : facile à tester unitairement.
String? authRedirect({
  required AsyncValue<AuthUser?> authState,
  required String location,
}) {
  // Session pas encore restaurée → écran de démarrage.
  if (authState.isLoading && !authState.hasValue) {
    return location == AppRoutes.splash ? null : AppRoutes.splash;
  }

  final isSignedIn = authState.value != null;
  final isOnAuthPage =
      location == AppRoutes.signIn || location == AppRoutes.signUp;

  if (!isSignedIn) return isOnAuthPage ? null : AppRoutes.signIn;
  if (isOnAuthPage || location == AppRoutes.splash) return AppRoutes.feed;
  return null;
}
