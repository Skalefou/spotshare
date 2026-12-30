import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../domain/usecases/save_spot.dart';
import 'spot_form_screen.dart';

/// Onglet « Créer ». Après publication, le formulaire est remis à zéro
/// (nouvelle clé) et la fiche du nouveau spot s'ouvre. Hors-ligne, un
/// message explique que le spot partira au retour du réseau.
class CreateSpotTab extends StatefulWidget {
  const CreateSpotTab({super.key});

  @override
  State<CreateSpotTab> createState() => _CreateSpotTabState();
}

class _CreateSpotTabState extends State<CreateSpotTab> {
  /// Change à chaque publication → Flutter recrée un formulaire vide.
  /// ValueNotifier : seul le formulaire est reconstruit.
  final _generation = ValueNotifier<int>(0);

  @override
  void dispose() {
    _generation.dispose();
    super.dispose();
  }

  void _onSaved(SavedSpot saved) {
    _generation.value++;
    if (saved.isPending) {
      // Pas encore de fiche à ouvrir : le spot n'existe que sur l'appareil.
      showInfoSnackBar(context, context.l10n.spotSavedOffline);
      return;
    }
    showInfoSnackBar(context, context.l10n.spotPublished);
    context.push(AppRoutes.spot(saved.id));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: _generation,
      builder: (context, generation, _) =>
          SpotFormScreen(key: ValueKey(generation), onSaved: _onSaved),
    );
  }
}
