import 'dart:math' as math;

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

  const GeoPosition._();

  static const double _earthRadiusMeters = 6371000;

  /// Distance « à vol d'oiseau » en mètres (formule de haversine), qui
  /// tient compte de la courbure de la Terre.
  double distanceTo(GeoPosition other) {
    final dLat = _radians(other.latitude - latitude);
    final dLng = _radians(other.longitude - longitude);
    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(_radians(latitude)) *
            math.cos(_radians(other.latitude)) *
            math.pow(math.sin(dLng / 2), 2);
    return 2 * _earthRadiusMeters * math.asin(math.sqrt(a));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;
}
