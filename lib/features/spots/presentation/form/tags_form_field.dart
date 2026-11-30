import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../domain/spot_validators.dart';
import 'spot_form_messages.dart';

/// Saisie des tags : on tape un mot puis Entrée ; chaque tag est une puce
/// supprimable.
class TagsFormField extends FormField<List<String>> {
  TagsFormField({super.initialValue, super.onSaved, super.key})
    : super(builder: (field) => _TagsFieldBody(field: field));
}

class _TagsFieldBody extends StatefulWidget {
  const _TagsFieldBody({required this.field});

  final FormFieldState<List<String>> field;

  @override
  State<_TagsFieldBody> createState() => _TagsFieldBodyState();
}

class _TagsFieldBodyState extends State<_TagsFieldBody> {
  final _input = TextEditingController();

  /// Message d'erreur du tag en cours de saisie. ValueNotifier : seul le
  /// champ de saisie se reconstruit quand il change.
  final _error = ValueNotifier<String?>(null);

  List<String> get _tags => widget.field.value ?? const [];

  @override
  void dispose() {
    _input.dispose();
    _error.dispose();
    super.dispose();
  }

  void _add(String value) {
    final error = SpotValidators.newTag(value, _tags);
    if (error != null) {
      _error.value = tagErrorMessage(error, context.l10n);
      return;
    }
    widget.field.didChange([..._tags, SpotValidators.normalizeTag(value)]);
    _input.clear();
    _error.value = null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<String?>(
          valueListenable: _error,
          builder: (context, error, _) => TextField(
            controller: _input,
            textInputAction: TextInputAction.done,
            onSubmitted: _add,
            decoration: InputDecoration(
              hintText: context.l10n.tagHint,
              prefixText: '#',
              errorText: (error?.isEmpty ?? true) ? null : error,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tag in _tags)
              InputChip(
                label: Text('#$tag'),
                onDeleted: () =>
                    widget.field.didChange([..._tags]..remove(tag)),
              ),
          ],
        ),
      ],
    );
  }
}
