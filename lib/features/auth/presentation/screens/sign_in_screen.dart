import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/loading_button.dart';
import '../../../../core/widgets/snackbars.dart';
import '../controllers/sign_in_controller.dart';
import '../widgets/auth_fields.dart';
import '../widgets/auth_layout.dart';
import '../widgets/or_divider.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: context.l10n.signInTitle,
      subtitle: context.l10n.signInSubtitle,
      child: const SignInForm(),
    );
  }
}

/// Formulaire de connexion. Stateful uniquement pour posséder les
/// TextEditingController (à libérer dans `dispose`) : aucun `setState`.
class SignInForm extends ConsumerStatefulWidget {
  const SignInForm({super.key});

  @override
  ConsumerState<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends ConsumerState<SignInForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    // Valide tous les champs et affiche les erreurs sous chacun d'eux.
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref.read(signInControllerProvider.notifier).signInWithEmail(
          email: _email.text,
          password: _password.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Effet de bord (SnackBar) quand l'état passe en erreur : `listen`
    // ne reconstruit pas le widget, il réagit seulement au changement.
    ref.listen(signInControllerProvider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isLoading = ref.watch(
      signInControllerProvider.select((state) => state.isLoading),
    );
    return Form(
      key: _formKey,
      // Validation en temps réel dès que l'utilisateur a touché un champ.
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EmailField(controller: _email),
            const SizedBox(height: 16),
            PasswordField(controller: _password, onSubmitted: _submit),
            const SizedBox(height: 24),
            LoadingButton(
              label: l10n.signInButton,
              isLoading: isLoading,
              onPressed: _submit,
            ),
            const OrDivider(),
            OutlinedButton.icon(
              onPressed: isLoading
                  ? null
                  : () => ref
                      .read(signInControllerProvider.notifier)
                      .signInWithGoogle(),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              icon: const Icon(Icons.account_circle_outlined),
              label: Text(l10n.continueWithGoogle),
            ),
            const SizedBox(height: 16),
            _SwitchToSignUp(enabled: !isLoading),
          ],
        ),
      ),
    );
  }
}

class _SwitchToSignUp extends StatelessWidget {
  const _SwitchToSignUp({required this.enabled});

  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(l10n.noAccountPrompt),
        TextButton(
          onPressed: enabled ? () => context.go(AppRoutes.signUp) : null,
          child: Text(l10n.signUpButton),
        ),
      ],
    );
  }
}
