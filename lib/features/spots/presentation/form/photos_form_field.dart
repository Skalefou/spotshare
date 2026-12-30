import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/photo_picker.dart';
import '../../domain/spot_photo.dart';
import '../../domain/spot_validators.dart';
import '../annotation/photo_annotation_screen.dart';
import '../widgets/spot_image.dart';

/// Photos du spot : prise de vue, galerie, annotation et suppression.
class PhotosFormField extends FormField<List<SpotPhoto>> {
  PhotosFormField({super.initialValue, super.onSaved, super.key})
    : super(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (photos) => (photos == null || photos.isEmpty) ? '' : null,
        builder: (field) => _PhotosFieldBody(field: field),
      );
}

class _PhotosFieldBody extends ConsumerWidget {
  const _PhotosFieldBody({required this.field});

  final FormFieldState<List<SpotPhoto>> field;

  List<SpotPhoto> get _photos => field.value ?? const [];

  Future<void> _add(
    BuildContext context,
    WidgetRef ref,
    PhotoSource source,
  ) async {
    try {
      final bytes = await ref.read(photoPickerProvider).pick(source);
      if (bytes != null) field.didChange([..._photos, LocalPhoto(bytes)]);
    } on Object catch (error) {
      if (context.mounted) showErrorSnackBar(context, error);
    }
  }

  Future<void> _annotate(BuildContext context, int index) async {
    final photo = _photos[index];
    if (photo is! LocalPhoto) return;
    final annotated = await Navigator.of(context).push<LocalPhoto>(
      MaterialPageRoute(builder: (_) => PhotoAnnotationScreen(photo: photo)),
    );
    if (annotated != null) {
      field.didChange([..._photos]..[index] = annotated);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final canAdd = _photos.length < SpotValidators.maxPhotos;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _photos.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) => _PhotoThumbnail(
              photo: _photos[index],
              onRemove: () => field.didChange([..._photos]..removeAt(index)),
              onAnnotate: () => _annotate(context, index),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: canAdd
                  ? () => _add(context, ref, PhotoSource.camera)
                  : null,
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l10n.takePhoto),
            ),
            OutlinedButton.icon(
              onPressed: canAdd
                  ? () => _add(context, ref, PhotoSource.gallery)
                  : null,
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(l10n.pickFromGallery),
            ),
          ],
        ),
        if (field.hasError)
          Text(l10n.photosRequired, style: TextStyle(color: colors.error))
        else if (!canAdd)
          Text(l10n.photosMax(SpotValidators.maxPhotos)),
      ],
    );
  }
}

/// Miniature avec boutons « dessiner » (photos locales) et « retirer ».
class _PhotoThumbnail extends StatelessWidget {
  const _PhotoThumbnail({
    required this.photo,
    required this.onRemove,
    required this.onAnnotate,
  });

  final SpotPhoto photo;
  final VoidCallback onRemove;
  final VoidCallback onAnnotate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cacheWidth = (120 * MediaQuery.devicePixelRatioOf(context)).round();
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox.square(
        dimension: 120,
        child: Stack(
          fit: StackFit.expand,
          children: [
            switch (photo) {
              RemotePhoto(:final url) => SpotImage(url: url),
              // cacheWidth : la miniature est décodée en petit.
              LocalPhoto(:final bytes) => Image.memory(
                bytes,
                fit: BoxFit.cover,
                cacheWidth: cacheWidth,
              ),
            },
            Positioned(
              top: 0,
              right: 0,
              child: IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                tooltip: l10n.removePhoto,
                icon: const Icon(Icons.close, size: 18),
                onPressed: onRemove,
              ),
            ),
            if (photo is LocalPhoto)
              Positioned(
                bottom: 0,
                right: 0,
                child: IconButton.filledTonal(
                  visualDensity: VisualDensity.compact,
                  tooltip: l10n.annotatePhoto,
                  icon: const Icon(Icons.draw_outlined, size: 18),
                  onPressed: onAnnotate,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
