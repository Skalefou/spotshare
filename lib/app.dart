import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/l10n/l10n.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/settings_controller.dart';

/// Widget racine : branche thème, langue et navigation.
class SpotShareApp extends ConsumerWidget {
  const SpotShareApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
      // On liste les délégués à la main au lieu de
      // `AppLocalizations.localizationsDelegates` : le code généré pointe vers
      // les traductions de l'ancien `flutter/material`, alors que l'app
      // utilise le package `material_ui` (ses propres textes : « Annuler »,
      // « Coller », sélecteur de date…).
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate, // material_ui
        GlobalCupertinoLocalizations.delegate, // cupertino_ui
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
