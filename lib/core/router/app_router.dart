import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/domain/auth_user.dart';
import '../../features/feed/presentation/feed_screen.dart';
import '../../features/map/presentation/map_screen.dart';
import '../../features/auth/presentation/auth_providers.dart';
import '../../features/auth/presentation/screens/sign_in_screen.dart';
import '../../features/auth/presentation/screens/sign_up_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/spots/presentation/form/create_spot_tab.dart';
import '../../features/spots/presentation/form/edit_spot_route.dart';
import '../../features/spots/presentation/screens/spot_detail_screen.dart';
import '../../features/spots/presentation/screens/spot_photos_route.dart';
import '../widgets/splash_view.dart';
import 'adaptive_shell.dart';
import 'app_routes.dart';
import 'auth_redirect.dart';
import 'tab_container.dart';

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
      uri: state.uri,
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
      StatefulShellRoute(
        navigatorContainerBuilder: (context, shell, children) => TabContainer(
          currentIndex: shell.currentIndex,
          children: children,
        ),
        builder: (context, state, shell) =>
            AdaptiveShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.feed,
                builder: (context, state) => const FeedScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.map,
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.create,
                builder: (context, state) => const CreateSpotTab(),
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
        path: '/spot/:spotId',
        builder: (context, state) =>
            SpotDetailScreen(spotId: state.pathParameters['spotId']!),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (context, state) =>
                EditSpotRoute(spotId: state.pathParameters['spotId']!),
          ),
          GoRoute(
            path: 'photos',
            // Fond transparent + fondu : la photo « Hero » s'agrandit
            // depuis la fiche au lieu d'un glissement de page classique.
            pageBuilder: (context, state) => CustomTransitionPage(
              opaque: false,
              child: SpotPhotosRoute(
                spotId: state.pathParameters['spotId']!,
                initialIndex:
                    int.tryParse(state.uri.queryParameters['index'] ?? '') ??
                        0,
              ),
              transitionsBuilder: (context, animation, _, child) =>
                  FadeTransition(opacity: animation, child: child),
            ),
          ),
        ],
      ),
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
