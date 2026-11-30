import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spotshare/core/storage/shared_preferences_provider.dart';
import 'package:spotshare/features/settings/domain/app_settings.dart';
import 'package:spotshare/features/settings/presentation/settings_controller.dart';

void main() {
  late ProviderContainer container;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
  });

  tearDown(() => container.dispose());

  test('setLanguage updates state and persists it', () async {
    await container
        .read(settingsControllerProvider.notifier)
        .setLanguage(AppLanguage.fr);

    expect(container.read(settingsControllerProvider).language, AppLanguage.fr);
    expect(prefs.getString('settings.language'), 'fr');
  });

  test('setTheme updates state and persists it', () async {
    await container
        .read(settingsControllerProvider.notifier)
        .setTheme(AppThemePreference.dark);

    expect(
      container.read(settingsControllerProvider).theme,
      AppThemePreference.dark,
    );
    expect(prefs.getString('settings.theme'), 'dark');
  });

  test('maps domain values to Flutter types', () {
    expect(AppLanguage.system.locale, isNull);
    expect(AppLanguage.en.locale, const Locale('en'));
    expect(AppThemePreference.dark.themeMode, ThemeMode.dark);
  });
}
