import 'geo_position.dart';
import 'spot_category.dart';
import 'spot_photo.dart';

/// Contenu du formulaire de création / édition d'un spot.
class SpotDraft {
  const SpotDraft({
    required this.title,
    required this.description,
    required this.category,
    required this.address,
    required this.position,
    required this.tags,
    required this.photos,
  });

  final String title;
  final String description;
  final SpotCategory? category;
  final String address;
  final GeoPosition? position;
  final List<String> tags;
  final List<SpotPhoto> photos;
}
