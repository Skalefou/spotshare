import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/loading_button.dart';
import '../../../../core/widgets/section_title.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../domain/geocoding_repository.dart';
import '../../domain/spot.dart';
import '../../domain/spot_category.dart';
import '../../domain/spot_draft.dart';
import '../../domain/spot_photo.dart';
import '../../domain/spot_validators.dart';
import '../../domain/usecases/save_spot.dart';
import 'category_form_field.dart';
import 'location_form_field.dart';
import 'photos_form_field.dart';
import 'spot_form_messages.dart';
import 'spot_form_providers.dart';
import 'tags_form_field.dart';

/// Formulaire de création ([existing] `null`) ou d'édition d'un spot.
///
/// Chaque champ est un `FormField` : il garde sa valeur, se valide en
/// temps réel (`onUserInteraction`) et ne reconstruit que lui-même.
class SpotFormScreen extends ConsumerStatefulWidget {
  const SpotFormScreen({
    required this.onSaved,
    this.existing,
    this.initialPhotos = const [],
    super.key,
  });

  final Spot? existing;

  /// Photos affichées à l'ouverture (édition).
  final List<SpotPhoto> initialPhotos;

  /// Appelé une fois le spot enregistré (publié ou en attente de réseau).
  final ValueChanged<SavedSpot> onSaved;

  @override
  ConsumerState<SpotFormScreen> createState() => _SpotFormScreenState();
}

class _SpotFormScreenState extends ConsumerState<SpotFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.existing?.title);
  late final _description = TextEditingController(
    text: widget.existing?.description,
  );

  // Valeurs recopiées par les `onSaved` des champs au moment d'enregistrer.
  List<SpotPhoto> _photos = const [];
  SpotCategory? _category;
  Place? _place;
  List<String> _tags = const [];

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    final draft = SpotDraft(
      title: _title.text,
      description: _description.text,
      category: _category,
      address: _place?.label ?? '',
      position: _place?.position,
      tags: _tags,
      photos: _photos,
    );
    final saved = await ref
        .read(saveSpotControllerProvider(widget.existing?.id).notifier)
        .save(draft, existing: widget.existing);
    if (saved != null && mounted) widget.onSaved(saved);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final existing = widget.existing;
    final provider = saveSpotControllerProvider(existing?.id);
    ref.listen(provider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isSaving = ref.watch(provider.select((s) => s.isLoading));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          existing == null ? l10n.createSpotTitle : l10n.editSpotTitle,
        ),
      ),
      body: _FormLayout(
        formKey: _formKey,
        children: [
          _Section(
            title: l10n.spotPhotosLabel,
            child: PhotosFormField(
              initialValue: widget.initialPhotos,
              onSaved: (value) => _photos = value ?? const [],
            ),
          ),
          _SpotTextFields(title: _title, description: _description),
          _Section(
            title: l10n.spotCategoryLabel,
            child: CategoryFormField(
              initialValue: existing?.category,
              onSaved: (value) => _category = value,
            ),
          ),
          _Section(
            title: l10n.spotLocationLabel,
            child: LocationFormField(
              initialValue: existing == null
                  ? null
                  : (label: existing.address, position: existing.position),
              onSaved: (value) => _place = value,
            ),
          ),
          _Section(
            title: l10n.spotTagsLabel,
            child: TagsFormField(
              initialValue: existing?.tags ?? const [],
              onSaved: (value) => _tags = value ?? const [],
            ),
          ),
          const SizedBox(height: 24),
          LoadingButton(
            label: existing == null ? l10n.publishSpot : l10n.saveChanges,
            isLoading: isSaving,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

/// Form + largeur limitée (confortable sur tablette) + défilement.
class _FormLayout extends StatelessWidget {
  const _FormLayout({required this.formKey, required this.children});

  final GlobalKey<FormState> formKey;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Form(
        key: formKey,
        // Pas d'autovalidateMode ici : le Form validerait TOUS les champs dès
        // le premier touché. Chaque champ se valide lui-même en temps réel.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            // Pas de ListView : elle détruit les champs sortis de l'écran, qui
            // ne seraient alors ni validés ni enregistrés par le Form.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Titre et description, validés avec les règles du domaine.
class _SpotTextFields extends StatelessWidget {
  const _SpotTextFields({required this.title, required this.description});

  final TextEditingController title;
  final TextEditingController description;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        TextFormField(
          controller: title,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          maxLength: SpotValidators.maxTitle,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(labelText: l10n.spotTitleLabel),
          validator: (value) => titleValidator(value, l10n),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: description,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          minLines: 3,
          maxLines: 8,
          maxLength: SpotValidators.maxDescription,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: l10n.spotDescriptionLabel,
            alignLabelWithHint: true,
          ),
          validator: (value) => descriptionValidator(value, l10n),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
