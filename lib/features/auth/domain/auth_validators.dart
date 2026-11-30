/// Règles de validation des champs d'authentification.
///
/// Placées dans le domaine (Dart pur) : ce sont des règles métier, testables
/// sans Flutter. L'UI traduit chaque erreur en message FR/EN.
enum EmailError { empty, invalid }

enum PasswordError { empty, tooShort }

enum DisplayNameError { empty, tooLong }

abstract final class AuthValidators {
  static const int minPasswordLength = 6; // minimum imposé par Firebase Auth
  static const int maxDisplayNameLength = 30;

  // Volontairement simple : Firebase fait la vérification définitive.
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static EmailError? email(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return EmailError.empty;
    if (!_emailRegex.hasMatch(trimmed)) return EmailError.invalid;
    return null;
  }

  static PasswordError? password(String value) {
    if (value.isEmpty) return PasswordError.empty;
    if (value.length < minPasswordLength) return PasswordError.tooShort;
    return null;
  }

  static DisplayNameError? displayName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return DisplayNameError.empty;
    if (trimmed.length > maxDisplayNameLength) return DisplayNameError.tooLong;
    return null;
  }
}
