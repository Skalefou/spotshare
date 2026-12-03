import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../spots/domain/spot.dart';
import '../../domain/share_service.dart';
import '../social_providers.dart';

/// Bouton « Partager » : ouvre la feuille de partage native avec un lien
/// vers la fiche du spot.
///
/// Pas d'état à afficher (la feuille de partage EST l'interface) : on se
/// contente de remonter une éventuelle erreur dans une SnackBar.
class ShareSpotButton extends ConsumerWidget {
  const ShareSpotButton({required this.spot, this.color, super.key});

  final Spot spot;
  final Color? color;

  Future<void> _share(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    try {
      await ref.read(shareSpotProvider)(
        spot: spot,
        message: (link) => l10n.shareSpotMessage(spot.title, '$link'),
        origin: _originOf(context),
      );
    } on Object catch (error) {
      if (context.mounted) showErrorSnackBar(context, error);
    }
  }

  /// Position du bouton à l'écran (ancre du popover sur iPad).
  ShareOrigin? _originOf(BuildContext context) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return null;
    final topLeft = box.localToGlobal(Offset.zero);
    return (
      left: topLeft.dx,
      top: topLeft.dy,
      width: box.size.width,
      height: box.size.height,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      tooltip: context.l10n.shareAction,
      color: color,
      icon: const Icon(Icons.share_outlined),
      onPressed: () => _share(context, ref),
    );
  }
}
