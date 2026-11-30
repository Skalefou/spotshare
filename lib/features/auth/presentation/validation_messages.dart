import '../../../core/l10n/l10n.dart';
import '../domain/auth_validators.dart';

// Traductions des erreurs de validation du domaine. Chaque fonction a la
// signature attendue par `TextFormField.validator` une fois partiellement
// appliquée : `validator: (v) => emailValidator(v, l10n)`.

String? emailValidator(String? value, AppLocalizations l10n) =>
    switch (AuthValidators.email(value ?? '')) {
      EmailError.empty => l10n.emailEmpty,
      EmailError.invalid => l10n.emailInvalid,
      null => null,
    };

String? passwordValidator(String? value, AppLocalizations l10n) =>
    switch (AuthValidators.password(value ?? '')) {
      PasswordError.empty => l10n.passwordEmpty,
      PasswordError.tooShort =>
        l10n.passwordTooShort(AuthValidators.minPasswordLength),
      null => null,
    };

String? displayNameValidator(String? value, AppLocalizations l10n) =>
    switch (AuthValidators.displayName(value ?? '')) {
      DisplayNameError.empty => l10n.displayNameEmpty,
      DisplayNameError.tooLong =>
        l10n.displayNameTooLong(AuthValidators.maxDisplayNameLength),
      null => null,
    };
