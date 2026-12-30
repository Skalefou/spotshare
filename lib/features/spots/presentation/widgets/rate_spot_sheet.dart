import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../../core/widgets/loading_button.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../domain/review.dart';
import '../../domain/usecases/submit_review.dart';
import '../controllers/rate_spot_controller.dart';
import '../spot_providers.dart';
import 'star_rating_field.dart';

/// Ouvre la feuille de notation d'un spot.
Future<void> showRateSpotSheet(BuildContext context, String spotId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: RateSpotSheet(spotId: spotId),
    ),
  );
}

/// Charge l'avis existant (s'il y en a un) puis affiche le formulaire.
class RateSpotSheet extends ConsumerWidget {
  const RateSpotSheet({required this.spotId, super.key});

  final String spotId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueWidget(
      value: ref.watch(myReviewProvider(spotId)),
      loading: const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      ),
      data: (review) => RateSpotForm(spotId: spotId, existing: review),
    );
  }
}

class RateSpotForm extends ConsumerStatefulWidget {
  const RateSpotForm({required this.spotId, this.existing, super.key});

  final String spotId;

  /// Avis déjà publié : on le pré-remplit pour qu'il puisse être modifié.
  final Review? existing;

  @override
  ConsumerState<RateSpotForm> createState() => _RateSpotFormState();
}

class _RateSpotFormState extends ConsumerState<RateSpotForm> {
  final _formKey = GlobalKey<FormState>();
  late final _comment = TextEditingController(text: widget.existing?.comment);
  int? _rating;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save(); // copie la note choisie dans _rating
    final saved = await ref
        .read(rateSpotControllerProvider(widget.spotId).notifier)
        .submit(rating: _rating!, comment: _comment.text);
    if (saved && mounted) {
      showInfoSnackBar(context, context.l10n.reviewSaved);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = rateSpotControllerProvider(widget.spotId);
    ref.listen(provider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isLoading = ref.watch(provider.select((s) => s.isLoading));
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionTitle(
              l10n.rateSheetTitle,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            StarRatingField(
              initialValue: widget.existing?.rating,
              onSaved: (value) => _rating = value,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _comment,
              maxLength: SubmitReview.maxCommentLength,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: l10n.reviewCommentHint),
            ),
            const SizedBox(height: 16),
            LoadingButton(
              label: l10n.publish,
              isLoading: isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
