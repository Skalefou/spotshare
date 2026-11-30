import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotshare/features/settings/data/shared_prefs_settings_repository.dart';
import 'package:spotshare/features/settings/domain/app_settings.dart';

void main() {
  Future<SharedPrefsSettingsRepository> createRepo([
    Map<String, Object> initial = const {},
  ]) async {
    SharedPreferences.setMockInitialValues(initial);
    return SharedPrefsSettingsRepository(await SharedPreferences.getInstance());
  }

  test('returns system defaults when nothing is stored', () async {
    final repo = await createRepo();
    expect(repo.load(), const AppSettings());
  });

  test('saves then loads the same settings', () async {
    final repo = await createRepo();
    const settings = AppSettings(
      language: AppLanguage.fr,
      theme: AppThemePreference.dark,
    );
    await repo.save(settings);
    expect(repo.load(), settings);
  });

  test('falls back to defaults on unknown stored values', () async {
    final repo = await createRepo({
      'settings.language': 'klingon',
      'settings.theme': 'neon',
    });
    expect(repo.load(), const AppSettings());
  });
}
