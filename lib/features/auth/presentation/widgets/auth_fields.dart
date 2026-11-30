import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../validation_messages.dart';

class EmailField extends StatelessWidget {
  const EmailField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.email],
      decoration: InputDecoration(
        labelText: l10n.emailLabel,
        prefixIcon: const Icon(Icons.email_outlined),
      ),
      validator: (value) => emailValidator(value, l10n),
    );
  }
}

class DisplayNameField extends StatelessWidget {
  const DisplayNameField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      controller: controller,
      textInputAction: TextInputAction.next,
      textCapitalization: TextCapitalization.words,
      autofillHints: const [AutofillHints.name],
      decoration: InputDecoration(
        labelText: l10n.displayNameLabel,
        prefixIcon: const Icon(Icons.person_outline),
      ),
      validator: (value) => displayNameValidator(value, l10n),
    );
  }
}

/// Champ mot de passe avec bouton « afficher / masquer ».
///
/// C'est un StatefulWidget : la visibilité est un état purement local à ce
/// champ. Le `setState` ne reconstruit que ce petit widget, pas la page.
class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.controller,
    this.isNewPassword = false,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;

  /// Active l'autofill « nouveau mot de passe » (inscription).
  final bool isNewPassword;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscured,
      textInputAction: TextInputAction.done,
      autofillHints: [
        if (widget.isNewPassword)
          AutofillHints.newPassword
        else
          AutofillHints.password,
      ],
      onFieldSubmitted: (_) => widget.onSubmitted?.call(),
      decoration: InputDecoration(
        labelText: l10n.passwordLabel,
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          tooltip: _obscured ? l10n.showPassword : l10n.hidePassword,
          icon: Icon(_obscured ? Icons.visibility : Icons.visibility_off),
          onPressed: () => setState(() => _obscured = !_obscured),
        ),
      ),
      validator: (value) => passwordValidator(value, l10n),
    );
  }
}
