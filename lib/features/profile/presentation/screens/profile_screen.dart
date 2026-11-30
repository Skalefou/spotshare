import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../profile_providers.dart';
import '../widgets/profile_dashboard.dart';

/// Onglet Profil : tableau de bord personnel.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.navProfile),
        actions: [
          IconButton(
            tooltip: l10n.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
          const _SignOutButton(),
        ],
      ),
      // Seul ce Consumer se reconstruit quand le profil change,
      // pas le Scaffold ni l'AppBar.
      body: SafeArea(
        child: Consumer(
          builder: (context, ref, _) => AsyncValueWidget(
            value: ref.watch(currentProfileProvider),
            onRetry: () => ref.invalidate(currentProfileProvider),
            data: (profile) => profile == null
                ? const _MissingProfile()
                : ProfileDashboard(profile: profile),
          ),
        ),
      ),
    );
  }
}

class _SignOutButton extends ConsumerWidget {
  const _SignOutButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: context.l10n.signOut,
      icon: const Icon(Icons.logout),
      onPressed: () async {
        try {
          // Le router redirige vers la connexion automatiquement.
          await ref.read(signOutProvider)();
        } on Object catch (error) {
          if (context.mounted) showErrorSnackBar(context, error);
        }
      },
    );
  }
}

/// Le compte existe mais pas son document Firestore (ex. création
/// interrompue) : on propose de le recréer.
class _MissingProfile extends ConsumerWidget {
  const _MissingProfile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.profileMissing),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: () async {
              final user = ref.read(authStateProvider).value;
              if (user == null) return;
              try {
                await ref.read(ensureProfileProvider)(user);
              } on Object catch (error) {
                if (context.mounted) showErrorSnackBar(context, error);
              }
            },
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
