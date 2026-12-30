import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/field_error_text.dart';

/// Sélection d'une note de 1 à 5 étoiles, intégrée au `Form`.
///
/// Hérite de [FormField] : la note choisie et son message d'erreur
/// (« Choisissez une note ») sont gérés comme ceux d'un champ texte.
class StarRatingField extends FormField<int> {
  StarRatingField({super.initialValue, super.onSaved, super.key})
      : super(
          validator: (value) => value == null ? '' : null,
          builder: (field) {
            final l10n = AppLocalizations.of(field.context);
            final colors = Theme.of(field.context).colorScheme;
            final value = field.value ?? 0;
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var star = 1; star <= 5; star++)
                      // Annonce « 4 étoiles, sélectionné » : sans cela, la
                      // note choisie ne serait que visuelle.
                      MergeSemantics(
                        child: Semantics(
                          selected: star == value,
                          child: IconButton(
                            iconSize: 40,
                            tooltip: l10n.starSemantics(star),
                            onPressed: () => field.didChange(star),
                            icon: Icon(
                              star <= value
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              color: colors.primary,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (field.hasError)
                  FieldErrorText(l10n.ratingRequired),
              ],
            );
          },
        );
}
