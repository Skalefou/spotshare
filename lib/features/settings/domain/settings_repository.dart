import 'app_settings.dart';

/// Contrat de persistance des préférences. Le domaine ne sait pas
/// *comment* elles sont stockées (SharedPreferences, Firestore, …).
abstract interface class SettingsRepository {
  AppSettings load();
  Future<void> save(AppSettings settings);
}
