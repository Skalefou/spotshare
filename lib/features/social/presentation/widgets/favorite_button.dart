import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../controllers/favorite_controller.dart';
import '../social_providers.dart';

/// Cœur « favori » avec micro-animation de rebond.
///
/// Ne se reconstruit que lorsque l'état favori de CE spot change
/// (voir `isFavoriteProvider`).
class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({required this.spotId, this.color, super.key});

  final String spotId;

  /// Couleur du cœur vide (ex. blanc sur une photo).
  final Color? color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(spotId));
    ref.listen(favoriteControllerProvider(spotId), (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final l10n = context.l10n;
    return IconButton(
      tooltip: isFavorite ? l10n.favoriteRemove : l10n.favoriteAdd,
      onPressed: () =>
          ref.read(favoriteControllerProvider(spotId).notifier).toggle(),
      icon: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        // Le nouveau cœur apparaît en grossissant : effet « pop ».
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.elasticOut),
          child: child,
        ),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          key: ValueKey(isFavorite),
          color: isFavorite ? Colors.redAccent : color,
        ),
      ),
    );
  }
}
