import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';

/// Langue choisie par l'utilisateur. [system] = suivre la langue du téléphone.
enum AppLanguage { system, fr, en }

/// Thème choisi par l'utilisateur. [system] = suivre le réglage du téléphone.
enum AppThemePreference { system, light, dark }

/// Préférences d'affichage de l'utilisateur (entité du domaine, Dart pur).
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(AppLanguage.system) AppLanguage language,
    @Default(AppThemePreference.system) AppThemePreference theme,
  }) = _AppSettings;
}
