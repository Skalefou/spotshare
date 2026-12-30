import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/// Un trait de dessin. Les points sont en coordonnées RELATIVES à l'image
/// (0 à 1) : le même trait peut être dessiné à l'écran (petit) et exporté
/// en pleine résolution (grand) sans déformation.
class Stroke {
  Stroke({required this.color, required this.relativeWidth});

  final Color color;

  /// Épaisseur en fraction de la largeur de l'image.
  final double relativeWidth;
  final List<Offset> points = [];
}

/// État du dessin, partagé entre la zone de dessin et la barre d'outils.
///
/// `ChangeNotifier` branché sur le `repaint` du CustomPainter : pendant
/// qu'on dessine, seul le canvas est repeint, aucun widget n'est
/// reconstruit, d'où un tracé fluide à 60/120 fps.
class DrawingController extends ChangeNotifier {
  /// Couleurs par nom (traduit par `brushColorName`).
  static const Map<String, Color> palette = {
    'red': Colors.red,
    'yellow': Colors.amber,
    'white': Colors.white,
    'black': Colors.black,
    'blue': Colors.blue,
  };

  /// Épaisseurs par nom (traduit par `brushSizeName`).
  static const Map<String, double> widths = {
    'thin': 0.006,
    'medium': 0.012,
    'thick': 0.025,
  };

  final List<Stroke> _strokes = [];
  Color color = palette.values.first;
  double relativeWidth = widths['medium']!;

  List<Stroke> get strokes => List.unmodifiable(_strokes);
  bool get isEmpty => _strokes.isEmpty;

  void selectColor(Color value) {
    color = value;
    notifyListeners();
  }

  void selectWidth(double value) {
    relativeWidth = value;
    notifyListeners();
  }

  void startStroke(Offset relativePoint) {
    _strokes.add(
      Stroke(color: color, relativeWidth: relativeWidth)
        ..points.add(relativePoint),
    );
    notifyListeners();
  }

  void extendStroke(Offset relativePoint) {
    if (_strokes.isEmpty) return;
    _strokes.last.points.add(relativePoint);
    notifyListeners();
  }

  void undo() {
    if (_strokes.isEmpty) return;
    _strokes.removeLast();
    notifyListeners();
  }

  void clear() {
    _strokes.clear();
    notifyListeners();
  }
}

/// Dessine les traits sur un canvas de taille [size].
void paintStrokes(Canvas canvas, Size size, List<Stroke> strokes) {
  for (final stroke in strokes) {
    final paint = Paint()
      ..color = stroke.color
      ..strokeWidth = stroke.relativeWidth * size.width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    final points = [
      for (final p in stroke.points)
        Offset(p.dx * size.width, p.dy * size.height),
    ];
    if (points.length == 1) {
      // Simple tap : un point.
      canvas.drawCircle(
        points.first,
        paint.strokeWidth / 2,
        paint..style = PaintingStyle.fill,
      );
      continue;
    }
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final point in points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(path, paint);
  }
}

class StrokesPainter extends CustomPainter {
  StrokesPainter(this.controller) : super(repaint: controller);

  final DrawingController controller;

  @override
  void paint(Canvas canvas, Size size) =>
      paintStrokes(canvas, size, controller.strokes);

  @override
  bool shouldRepaint(StrokesPainter oldDelegate) =>
      oldDelegate.controller != controller;
}

/// Fusionne l'image et les traits en une nouvelle image PNG, à la
/// résolution d'origine de la photo.
Future<Uint8List> exportAnnotatedImage(
  ui.Image image,
  List<Stroke> strokes,
) async {
  final size = Size(image.width.toDouble(), image.height.toDouble());
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..drawImage(image, Offset.zero, Paint());
  paintStrokes(canvas, size, strokes);
  final rendered = await recorder.endRecording().toImage(
    image.width,
    image.height,
  );
  final data = await rendered.toByteData(format: ui.ImageByteFormat.png);
  rendered.dispose();
  return data!.buffer.asUint8List();
}
