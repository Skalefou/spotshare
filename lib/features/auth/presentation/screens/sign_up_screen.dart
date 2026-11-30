import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/loading_button.dart';
import '../../../../core/widgets/snackbars.dart';
import '../controllers/sign_up_controller.dart';
import '../widgets/auth_fields.dart';
import '../widgets/auth_layout.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: context.l10n.signUpTitle,
      child: const SignUpForm(),
    );
  }
}

class SignUpForm extends ConsumerStatefulWidget {
  const SignUpForm({super.key});

  @override
  ConsumerState<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends ConsumerState<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref.read(signUpControllerProvider.notifier).signUp(
          displayName: _name.text,
          email: _email.text,
          password: _password.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(signUpControllerProvider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isLoading = ref.watch(
      signUpControllerProvider.select((state) => state.isLoading),
    );
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DisplayNameField(controller: _name),
            const SizedBox(height: 16),
            EmailField(controller: _email),
            const SizedBox(height: 16),
            PasswordField(
              controller: _password,
              isNewPassword: true,
              onSubmitted: _submit,
            ),
            const SizedBox(height: 24),
            LoadingButton(
              label: l10n.signUpButton,
              isLoading: isLoading,
              onPressed: _submit,
            ),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(l10n.haveAccountPrompt),
                TextButton(
                  onPressed:
                      isLoading ? null : () => context.go(AppRoutes.signIn),
                  child: Text(l10n.signInButton),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
