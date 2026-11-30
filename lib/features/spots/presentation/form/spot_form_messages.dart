import '../../../../core/l10n/l10n.dart';
import '../../domain/spot_validators.dart';

// Traduction des erreurs de validation du domaine (formulaire de spot).

String? titleValidator(String? value, AppLocalizations l10n) =>
    switch (SpotValidators.title(value ?? '')) {
      TitleError.empty => l10n.titleEmpty,
      TitleError.tooShort => l10n.textTooShort(SpotValidators.minTitle),
      TitleError.tooLong => l10n.textTooLong(SpotValidators.maxTitle),
      null => null,
    };

String? descriptionValidator(String? value, AppLocalizations l10n) =>
    switch (SpotValidators.description(value ?? '')) {
      DescriptionError.empty => l10n.descriptionEmpty,
      DescriptionError.tooLong => l10n.textTooLong(
        SpotValidators.maxDescription,
      ),
      null => null,
    };

String tagErrorMessage(TagError error, AppLocalizations l10n) =>
    switch (error) {
      TagError.empty => '',
      TagError.tooLong => l10n.textTooLong(SpotValidators.maxTagLength),
      TagError.duplicate => l10n.tagDuplicate,
      TagError.tooMany => l10n.tagsTooMany(SpotValidators.maxTags),
    };
