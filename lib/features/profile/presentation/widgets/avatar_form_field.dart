import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../spots/data/spot_data_providers.dart';
import '../../../spots/domain/photo_picker.dart';
import '../../domain/avatar_change.dart';
import 'user_avatar.dart';

/// Photo de profil modifiable : aperçu immédiat de la photo choisie,
/// envoyée seulement quand on enregistre le formulaire.
///
/// Un `FormField` garde la valeur choisie et ne reconstruit que lui-même
/// (même principe que les champs du formulaire de spot).
class AvatarFormField extends FormField<AvatarChange> {
  AvatarFormField({
    required String name,
    required String? currentUrl,
    required Object heroTag,
    super.onSaved,
    super.key,
  }) : super(
          initialValue: const KeepAvatar(),
          builder: (field) => _AvatarFieldBody(
            field: field,
            name: name,
            currentUrl: currentUrl,
            heroTag: heroTag,
          ),
        );
}

class _AvatarFieldBody extends ConsumerWidget {
  const _AvatarFieldBody({
    required this.field,
    required this.name,
    required this.currentUrl,
    required this.heroTag,
  });

  static const double _radius = 48;

  /// Un avatar est affiché en 96 dp : 512 px suffisent largement et
  /// pèsent quelques dizaines de Ko.
  static const double _maxDimension = 512;

  final FormFieldState<AvatarChange> field;
  final String name;
  final String? currentUrl;
  final Object heroTag;

  bool get _hasPhoto => switch (field.value) {
        ReplaceAvatar() => true,
        RemoveAvatar() => false,
        _ => currentUrl != null && currentUrl!.isNotEmpty,
      };

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    PhotoSource source,
  ) async {
    try {
      final bytes = await ref
          .read(photoPickerProvider)
          .pick(source, maxDimension: _maxDimension);
      if (bytes != null) field.didChange(ReplaceAvatar(bytes));
    } on Object catch (error) {
      if (context.mounted) showErrorSnackBar(context, error);
    }
  }

  Future<void> _openMenu(BuildContext context, WidgetRef ref) async {
    final action = await showModalBottomSheet<_AvatarAction>(
      context: context,
      showDragHandle: true,
      builder: (_) => _AvatarMenu(canRemove: _hasPhoto),
    );
    if (!context.mounted) return;
    switch (action) {
      case _AvatarAction.camera:
        await _pick(context, ref, PhotoSource.camera);
      case _AvatarAction.gallery:
        await _pick(context, ref, PhotoSource.gallery);
      case _AvatarAction.remove:
        field.didChange(const RemoveAvatar());
      case null:
        break; // menu fermé sans choix
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preview = switch (field.value) {
      ReplaceAvatar(:final bytes) => CircleAvatar(
          radius: _radius,
          backgroundImage: MemoryImage(bytes),
        ),
      RemoveAvatar() => UserAvatar(name: name, radius: _radius),
      _ => UserAvatar(name: name, imageUrl: currentUrl, radius: _radius),
    };
    return Center(
      child: Stack(
        children: [
          Hero(
            tag: heroTag,
            // Transition douce entre l'ancienne et la nouvelle photo.
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: KeyedSubtree(key: ValueKey(field.value), child: preview),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: IconButton.filled(
              tooltip: context.l10n.changeAvatar,
              iconSize: 18,
              icon: const Icon(Icons.photo_camera_outlined),
              onPressed: () => _openMenu(context, ref),
            ),
          ),
        ],
      ),
    );
  }
}

enum _AvatarAction { camera, gallery, remove }

class _AvatarMenu extends StatelessWidget {
  const _AvatarMenu({required this.canRemove});

  final bool canRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void choose(_AvatarAction action) => Navigator.of(context).pop(action);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.photo_camera_outlined),
            title: Text(l10n.takePhoto),
            onTap: () => choose(_AvatarAction.camera),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.pickFromGallery),
            onTap: () => choose(_AvatarAction.gallery),
          ),
          if (canRemove)
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.removeAvatar),
              onTap: () => choose(_AvatarAction.remove),
            ),
        ],
      ),
    );
  }
}
