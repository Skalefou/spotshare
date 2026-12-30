import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/l10n.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/settings_controller.dart';
import 'features/spots/presentation/sync/pending_spots_sync.dart';

/// Widget racine : branche thème, langue et navigation.
class SpotShareApp extends ConsumerWidget {
  const SpotShareApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Garde la synchronisation active sur tous les écrans. `listen` et non
    // `watch` : une synchronisation ne doit pas reconstruire MaterialApp.
    ref.listen(pendingSpotsSyncProvider, (_, _) {});

    // `select` : on ne reconstruit MaterialApp que si langue/thème changent.
    final locale = ref.watch(
      settingsControllerProvider.select((s) => s.language.locale),
    );
    final themeMode = ref.watch(
      settingsControllerProvider.select((s) => s.theme.themeMode),
    );
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
