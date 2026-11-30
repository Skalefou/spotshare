import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/spot_category.dart';

/// Libellés traduits et icônes des catégories (couche présentation).
extension SpotCategoryUi on SpotCategory {
  String label(AppLocalizations l10n) => switch (this) {
        SpotCategory.cafe => l10n.categoryCafe,
        SpotCategory.viewpoint => l10n.categoryViewpoint,
        SpotCategory.streetArt => l10n.categoryStreetArt,
        SpotCategory.restaurant => l10n.categoryRestaurant,
        SpotCategory.park => l10n.categoryPark,
      };

  IconData get icon => switch (this) {
        SpotCategory.cafe => Icons.local_cafe_outlined,
        SpotCategory.viewpoint => Icons.landscape_outlined,
        SpotCategory.streetArt => Icons.brush_outlined,
        SpotCategory.restaurant => Icons.restaurant_outlined,
        SpotCategory.park => Icons.park_outlined,
      };
}
