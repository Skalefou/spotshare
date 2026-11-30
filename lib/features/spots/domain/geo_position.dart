import 'package:freezed_annotation/freezed_annotation.dart';

part 'geo_position.freezed.dart';

/// Value object : coordonnées GPS valides (le constructeur les vérifie).
@freezed
abstract class GeoPosition with _$GeoPosition {
  @Assert('latitude >= -90 && latitude <= 90', 'latitude out of range')
  @Assert('longitude >= -180 && longitude <= 180', 'longitude out of range')
  const factory GeoPosition({
    required double latitude,
    required double longitude,
  }) = _GeoPosition;
}
