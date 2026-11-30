import 'package:shared_preferences/shared_preferences.dart';

import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

/// Implémentation de [SettingsRepository] basée sur SharedPreferences.
///
/// On stocke le `name` des enums (ex. "fr", "dark") : lisible et robuste
/// si on réordonne les valeurs de l'enum plus tard.
class SharedPrefsSettingsRepository implements SettingsRepository {
  SharedPrefsSettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _languageKey = 'settings.language';
  static const _themeKey = 'settings.theme';

  @override
  AppSettings load() => AppSettings(
        language: _readEnum(AppLanguage.values, _languageKey) ??
            AppLanguage.system,
        theme: _readEnum(AppThemePreference.values, _themeKey) ??
            AppThemePreference.system,
      );

  @override
  Future<void> save(AppSettings settings) async {
    await _prefs.setString(_languageKey, settings.language.name);
    await _prefs.setString(_themeKey, settings.theme.name);
  }

  /// Retrouve la valeur d'enum stockée, ou `null` si absente/inconnue.
  T? _readEnum<T extends Enum>(List<T> values, String key) {
    final stored = _prefs.getString(key);
    for (final value in values) {
      if (value.name == stored) return value;
    }
    return null;
  }
}
