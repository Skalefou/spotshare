import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../connectivity/offline_banner.dart';
import '../l10n/l10n.dart';
import '../layout/breakpoints.dart';

/// Squelette de l'app connectée : onglets principaux + contenu.
///
/// - Téléphone (< 600 dp) : [NavigationBar] en bas.
/// - Tablette / paysage large : [NavigationRail] à gauche.
///
/// [navigationShell] vient de `StatefulShellRoute` (go_router) : chaque onglet
/// garde sa propre pile de navigation et son état (position de scroll…).
class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) => navigationShell.goBranch(
        index,
        // Re-taper l'onglet courant ramène à sa racine.
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context) {
    final destinations = _destinations(context.l10n);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width < Breakpoints.medium) {
          return Scaffold(
            body: _ShellContent(navigationShell: navigationShell),
            bottomNavigationBar: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              destinations: [
                for (final d in destinations)
                  NavigationDestination(
                    icon: Icon(d.icon),
                    selectedIcon: Icon(d.selectedIcon),
                    label: d.label,
                  ),
              ],
            ),
          );
        }
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                right: false,
                child: NavigationRail(
                  extended: width >= Breakpoints.expanded,
                  labelType: width >= Breakpoints.expanded
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _onSelect,
                  destinations: [
                    for (final d in destinations)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        selectedIcon: Icon(d.selectedIcon),
                        label: Text(d.label),
                      ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                child: _ShellContent(navigationShell: navigationShell),
              ),
            ],
          ),
        );
      },
    );
  }

  // L'ordre doit correspondre à l'ordre des branches dans app_router.dart.
  static List<_Destination> _destinations(AppLocalizations l10n) => [
        (icon: Icons.dynamic_feed_outlined, selectedIcon: Icons.dynamic_feed, label: l10n.navFeed),
        (icon: Icons.map_outlined, selectedIcon: Icons.map, label: l10n.navMap),
        (icon: Icons.add_box_outlined, selectedIcon: Icons.add_box, label: l10n.navCreate),
        (icon: Icons.person_outline, selectedIcon: Icons.person, label: l10n.navProfile),
      ];
}

/// Onglet courant, avec le bandeau « hors-ligne » en dessous : visible sur
/// tous les onglets sans recouvrir le contenu.
class _ShellContent extends StatelessWidget {
  const _ShellContent({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: navigationShell),
        const OfflineBanner(),
      ],
    );
  }
}

/// Record Dart 3 : décrit un onglet sans créer de classe dédiée.
typedef _Destination = ({IconData icon, IconData selectedIcon, String label});
