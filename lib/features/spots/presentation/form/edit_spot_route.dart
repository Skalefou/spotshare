import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../../core/widgets/snackbars.dart';
import '../spot_providers.dart';
import 'spot_form_screen.dart';

/// Route `/spot/:id/edit` : charge le spot puis ouvre le formulaire prérempli.
class EditSpotRoute extends ConsumerWidget {
  const EditSpotRoute({required this.spotId, super.key});

  final String spotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // La clé (id du spot) est stable : si le spot change en temps réel
    // (note, likes…), le formulaire est mis à jour sans être recréé,
    // donc la saisie en cours n'est pas perdue.
    final spot = ref.watch(spotDetailsProvider(spotId));
    final loaded = spot.value;
    if (loaded != null) {
      return SpotFormScreen(
        key: ValueKey(loaded.id),
        existing: loaded,
        onSaved: (_) {
          showInfoSnackBar(context, context.l10n.spotUpdated);
          context.pop();
        },
      );
    }
    return Scaffold(
      appBar: AppBar(),
      body: AsyncValueWidget(
        value: spot,
        data: (_) => Center(child: Text(context.l10n.spotNotFound)),
      ),
    );
  }
}
