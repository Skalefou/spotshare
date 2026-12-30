import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../../../social/presentation/social_providers.dart';
import '../../../spots/presentation/widgets/spot_strip.dart';
import 'dashboard_section.dart';

/// Accès rapide aux spots mis en favoris.
class FavoriteSpotsSection extends ConsumerWidget {
  const FavoriteSpotsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
    return DashboardSection(
      title: l10n.myFavorites,
      icon: Icons.favorite_outline,
      child: AsyncValueWidget(
        value: ref.watch(favoriteSpotsProvider),
        onRetry: () => ref.invalidate(favoriteSpotIdsProvider),
        data: (spots) => spots.isEmpty
            ? DashboardEmptyMessage(l10n.myFavoritesEmpty)
            : SpotStrip(
                spots: spots,
                // Mes propres spots sont déjà animés dans « Mes spots ».
                hasHero: (spot) => spot.authorId != uid,
              ),
      ),
    );
  }
}
