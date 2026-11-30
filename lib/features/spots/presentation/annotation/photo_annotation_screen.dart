import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../domain/spot_photo.dart';
import 'drawing_controller.dart';
import 'drawing_toolbar.dart';

/// Annotation d'une photo au doigt. Retourne la photo annotée
/// (ou `null` si l'utilisateur quitte sans valider).
class PhotoAnnotationScreen extends StatefulWidget {
  const PhotoAnnotationScreen({required this.photo, super.key});

  final LocalPhoto photo;

  @override
  State<PhotoAnnotationScreen> createState() => _PhotoAnnotationScreenState();
}

class _PhotoAnnotationScreenState extends State<PhotoAnnotationScreen> {
  final _drawing = DrawingController();

  /// Décodage de la photo (nécessaire pour connaître ses proportions
  /// et pour l'export en pleine résolution).
  late final Future<ui.Image> _image = decodeImageFromList(widget.photo.bytes);

  /// Export en cours : seul le bouton « Terminé » l'écoute.
  final _exporting = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _drawing.dispose();
    _exporting.dispose();
    super.dispose();
  }

  Future<void> _done() async {
    final navigator = Navigator.of(context);
    if (_drawing.isEmpty) {
      navigator.pop(); // rien dessiné : photo inchangée
      return;
    }
    _exporting.value = true;
    final bytes = await exportAnnotatedImage(await _image, _drawing.strokes);
    navigator.pop(LocalPhoto(bytes, contentType: 'image/png'));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(l10n.annotationTitle),
        actions: [
          IconButton(
            tooltip: l10n.undo,
            icon: const Icon(Icons.undo),
            onPressed: _drawing.undo,
          ),
          IconButton(
            tooltip: l10n.clearDrawing,
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: _drawing.clear,
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _exporting,
            builder: (context, exporting, _) => IconButton(
              tooltip: l10n.done,
              icon: exporting
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.check),
              onPressed: exporting ? null : _done,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<ui.Image>(
                future: _image,
                builder: (context, snapshot) {
                  final image = snapshot.data;
                  if (image == null) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return _DrawingArea(
                    bytes: widget.photo.bytes,
                    aspectRatio: image.width / image.height,
                    drawing: _drawing,
                  );
                },
              ),
            ),
            DrawingToolbar(drawing: _drawing),
          ],
        ),
      ),
    );
  }
}

/// Photo + calque de dessin, aux proportions exactes de la photo.
class _DrawingArea extends StatelessWidget {
  const _DrawingArea({
    required this.bytes,
    required this.aspectRatio,
    required this.drawing,
  });

  final Uint8List bytes;
  final double aspectRatio;
  final DrawingController drawing;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            // Position du doigt → coordonnées relatives (0..1).
            Offset relative(Offset p) => Offset(
              (p.dx / size.width).clamp(0, 1),
              (p.dy / size.height).clamp(0, 1),
            );
            return GestureDetector(
              onPanStart: (d) => drawing.startStroke(relative(d.localPosition)),
              onPanUpdate: (d) =>
                  drawing.extendStroke(relative(d.localPosition)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.memory(bytes, fit: BoxFit.fill, gaplessPlayback: true),
                  RepaintBoundary(
                    child: CustomPaint(painter: StrokesPainter(drawing)),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
