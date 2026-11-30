import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/domain/auth_user.dart';
import '../../features/auth/presentation/auth_providers.dart';
import '../../features/auth/presentation/screens/sign_in_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../l10n/l10n.dart';
import '../widgets/coming_soon_view.dart';
import '../widgets/splash_view.dart';
import 'adaptive_shell.dart';
import 'app_routes.dart';
import 'auth_redirect.dart';

part 'app_router.g.dart';

/// Configuration de la navigation (go_router).
///
/// `keepAlive` : le router est créé une seule fois pour toute la vie de l'app.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  // go_router ne connaît pas Riverpod : on lui fournit un Listenable qui
  // notifie à chaque changement d'état d'auth, ce qui relance `redirect`.
  // Le router n'est PAS recréé (on utilise `listen`, pas `watch`).
  final authListenable = ValueNotifier<AsyncValue<AuthUser?>>(
    const AsyncLoading(),
  );
  ref
    ..listen(
      authStateProvider,
      (_, next) => authListenable.value = next,
      fireImmediately: true,
    )
    ..onDispose(authListenable.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.feed,
    refreshListenable: authListenable,
    redirect: (context, state) => authRedirect(
      authState: authListenable.value,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      // Un onglet = une branche, avec sa propre pile de navigation.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            AdaptiveShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.feed,
                builder: (context, state) => ComingSoonView(
                  title: context.l10n.navFeed,
                  icon: Icons.dynamic_feed,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.map,
                builder: (context, state) => ComingSoonView(
                  title: context.l10n.navMap,
                  icon: Icons.map,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.create,
                builder: (context, state) => ComingSoonView(
                  title: context.l10n.navCreate,
                  icon: Icons.add_box,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      // Hors du shell : s'affiche en plein écran, par-dessus les onglets.
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
