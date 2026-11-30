import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/settings/presentation/settings_screen.dart';
import '../l10n/l10n.dart';
import '../widgets/coming_soon_view.dart';
import 'adaptive_shell.dart';
import 'app_routes.dart';

part 'app_router.g.dart';

/// Configuration de la navigation (go_router).
///
/// `keepAlive` : le router est créé une seule fois pour toute la vie de l'app.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.feed,
    routes: [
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
                builder: (context, state) => ComingSoonView(
                  title: context.l10n.navProfile,
                  icon: Icons.person,
                  actions: [
                    IconButton(
                      tooltip: context.l10n.settingsTitle,
                      icon: const Icon(Icons.settings),
                      onPressed: () => context.push(AppRoutes.settings),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      // Hors du shell : s'affiche en plein écran, par-dessus les onglets.
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
