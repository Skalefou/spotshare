import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/section_title.dart';
import '../domain/app_settings.dart';
import 'settings_controller.dart';

/// Écran des préférences : langue et thème, persistés localement.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionTitle(l10n.settingsLanguage),
            const _LanguageSelector(),
            const SizedBox(height: 24),
            _SectionTitle(l10n.settingsTheme),
            const _ThemeSelector(),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SectionTitle(text),
      );
}

/// `select` : ce widget ne se reconstruit QUE si la langue change,
/// pas quand le thème change (rebuild chirurgical).
class _LanguageSelector extends ConsumerWidget {
  const _LanguageSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final language = ref.watch(
      settingsControllerProvider.select((s) => s.language),
    );
    return SegmentedButton<AppLanguage>(
      segments: [
        ButtonSegment(value: AppLanguage.system, label: Text(l10n.optionSystem)),
        ButtonSegment(value: AppLanguage.fr, label: Text(l10n.languageFrench)),
        ButtonSegment(value: AppLanguage.en, label: Text(l10n.languageEnglish)),
      ],
      selected: {language},
      onSelectionChanged: (selection) => ref
          .read(settingsControllerProvider.notifier)
          .setLanguage(selection.single),
    );
  }
}

class _ThemeSelector extends ConsumerWidget {
  const _ThemeSelector();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = ref.watch(settingsControllerProvider.select((s) => s.theme));
    return SegmentedButton<AppThemePreference>(
      segments: [
        ButtonSegment(
          value: AppThemePreference.system,
          icon: const Icon(Icons.brightness_auto),
          label: Text(l10n.optionSystem),
        ),
        ButtonSegment(
          value: AppThemePreference.light,
          icon: const Icon(Icons.light_mode),
          label: Text(l10n.themeLight),
        ),
        ButtonSegment(
          value: AppThemePreference.dark,
          icon: const Icon(Icons.dark_mode),
          label: Text(l10n.themeDark),
        ),
      ],
      selected: {theme},
      onSelectionChanged: (selection) => ref
          .read(settingsControllerProvider.notifier)
          .setTheme(selection.single),
    );
  }
}
