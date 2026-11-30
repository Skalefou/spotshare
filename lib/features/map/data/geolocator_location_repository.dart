import 'package:geolocator/geolocator.dart';

import '../../../core/error/failure.dart';
import '../../spots/domain/geo_position.dart';
import '../domain/location_repository.dart';

/// Implémentation basée sur le package `geolocator` (GPS natif).
class GeolocatorLocationRepository implements LocationRepository {
  const GeolocatorLocationRepository();

  @override
  Future<GeoPosition> currentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationFailure(LocationFailureReason.serviceDisabled);
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Affiche la popup système de permission.
      permission = await Geolocator.requestPermission();
    }
    switch (permission) {
      case LocationPermission.denied:
        throw const LocationFailure(LocationFailureReason.permissionDenied);
      case LocationPermission.deniedForever:
        throw const LocationFailure(LocationFailureReason.deniedForever);
      case LocationPermission.whileInUse ||
            LocationPermission.always ||
            LocationPermission.unableToDetermine:
        break;
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 10),
        ),
      );
      return _toDomain(position);
    } on Object {
      // Pas de fix GPS à temps (intérieur…) : dernière position connue.
      final last = await Geolocator.getLastKnownPosition();
      if (last == null) rethrow;
      return _toDomain(last);
    }
  }

  @override
  Future<void> openSettings({required bool locationServices}) async {
    if (locationServices) {
      await Geolocator.openLocationSettings();
    } else {
      await Geolocator.openAppSettings();
    }
  }

  static GeoPosition _toDomain(Position p) =>
      GeoPosition(latitude: p.latitude, longitude: p.longitude);
}
