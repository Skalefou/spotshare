import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../spots/domain/spot_category.dart';
import '../../../spots/presentation/spot_category_ui.dart';

/// Sélection multiple de catégories, intégrée au `Form` via [FormField].
///
/// `FormField` garde la sélection en cours ; `field.didChange` ne
/// reconstruit que ce champ, pas tout le formulaire.
class CategoryPickerField extends FormField<Set<SpotCategory>> {
  CategoryPickerField({
    required Set<SpotCategory> super.initialValue,
    super.onSaved,
    super.key,
  }) : super(
          builder: (field) {
            final l10n = AppLocalizations.of(field.context);
            final selected = field.value ?? const <SpotCategory>{};
            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final category in SpotCategory.values)
                  FilterChip(
                    avatar: Icon(category.icon, size: 18),
                    label: Text(category.label(l10n)),
                    selected: selected.contains(category),
                    onSelected: (isSelected) => field.didChange(
                      isSelected
                          ? {...selected, category}
                          : ({...selected}..remove(category)),
                    ),
                  ),
              ],
            );
          },
        );
}
