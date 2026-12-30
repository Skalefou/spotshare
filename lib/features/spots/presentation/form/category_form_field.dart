import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../domain/spot_category.dart';
import '../spot_category_ui.dart';

/// Choix de la catégorie (obligatoire).
class CategoryFormField extends FormField<SpotCategory> {
  CategoryFormField({super.initialValue, super.onSaved, super.key})
    : super(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (value) => value == null ? '' : null,
        builder: (field) {
          final l10n = AppLocalizations.of(field.context);
          final colors = Theme.of(field.context).colorScheme;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in SpotCategory.values)
                    ChoiceChip(
                      avatar: Icon(category.icon, size: 18),
                      label: Text(category.label(l10n)),
                      selected: field.value == category,
                      onSelected: (_) => field.didChange(category),
                    ),
                ],
              ),
              if (field.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    l10n.categoryRequired,
                    style: TextStyle(color: colors.error),
                  ),
                ),
            ],
          );
        },
      );
}
