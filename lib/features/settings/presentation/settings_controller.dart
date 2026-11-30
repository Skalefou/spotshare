import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/storage/shared_preferences_provider.dart';
import '../data/shared_prefs_settings_repository.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

part 'settings_controller.g.dart';

@Riverpod(keepAlive: true)
SettingsRepository settingsRepository(Ref ref) =>
    SharedPrefsSettingsRepository(ref.watch(sharedPreferencesProvider));

/// Expose les préférences et permet de les modifier.
///
/// L'état est synchrone : les préférences sont déjà en mémoire au démarrage
/// (SharedPreferences chargé dans `main`), il n'y a donc pas d'état Loading.
@Riverpod(keepAlive: true)
class SettingsController extends _$SettingsController {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> setLanguage(AppLanguage language) =>
      _update(state.copyWith(language: language));

  Future<void> setTheme(AppThemePreference theme) =>
      _update(state.copyWith(theme: theme));

  // Mise à jour optimiste : l'UI change immédiatement, puis on persiste.
  Future<void> _update(AppSettings settings) {
    state = settings;
    return ref.read(settingsRepositoryProvider).save(settings);
  }
}

/// Conversions domaine → Flutter, gardées dans la couche présentation
/// pour que le domaine reste indépendant de Flutter.
extension AppLanguageX on AppLanguage {
  /// `null` = laisser Flutter choisir selon la langue du téléphone.
  Locale? get locale => switch (this) {
        AppLanguage.system => null,
        AppLanguage.fr => const Locale('fr'),
        AppLanguage.en => const Locale('en'),
      };
}

extension AppThemePreferenceX on AppThemePreference {
  ThemeMode get themeMode => switch (this) {
        AppThemePreference.system => ThemeMode.system,
        AppThemePreference.light => ThemeMode.light,
        AppThemePreference.dark => ThemeMode.dark,
      };
}
