import 'spot_draft.dart';

enum TitleError { empty, tooShort, tooLong }

enum DescriptionError { empty, tooLong }

enum TagError { empty, tooLong, duplicate, tooMany }

/// Règles de saisie d'un spot (miroir des règles Firestore).
///
/// Utilisées champ par champ par le formulaire (validation en temps réel)
/// ET globalement par le use case avant l'envoi.
abstract final class SpotValidators {
  static const int minTitle = 3;
  static const int maxTitle = 80;
  static const int maxDescription = 2000;
  static const int maxTags = 10;
  static const int maxTagLength = 20;
  static const int maxPhotos = 6;

  static TitleError? title(String value) {
    final length = value.trim().length;
    if (length == 0) return TitleError.empty;
    if (length < minTitle) return TitleError.tooShort;
    if (length > maxTitle) return TitleError.tooLong;
    return null;
  }

  static DescriptionError? description(String value) {
    final length = value.trim().length;
    if (length == 0) return DescriptionError.empty;
    if (length > maxDescription) return DescriptionError.tooLong;
    return null;
  }

  /// Valide un tag avant de l'ajouter à [existing].
  static TagError? newTag(String value, List<String> existing) {
    final tag = normalizeTag(value);
    if (tag.isEmpty) return TagError.empty;
    if (tag.length > maxTagLength) return TagError.tooLong;
    if (existing.contains(tag)) return TagError.duplicate;
    if (existing.length >= maxTags) return TagError.tooMany;
    return null;
  }

  /// Tags en minuscules, sans `#` ni espaces superflus.
  static String normalizeTag(String value) =>
      value.trim().replaceFirst(RegExp('^#+'), '').toLowerCase();

  /// `true` si le brouillon peut être enregistré.
  static bool isValid(SpotDraft draft) =>
      title(draft.title) == null &&
      description(draft.description) == null &&
      draft.category != null &&
      draft.position != null &&
      draft.address.trim().isNotEmpty &&
      draft.photos.isNotEmpty &&
      draft.photos.length <= maxPhotos &&
      draft.tags.length <= maxTags;
}
