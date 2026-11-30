// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(locationRepository)
final locationRepositoryProvider = LocationRepositoryProvider._();

final class LocationRepositoryProvider
    extends
        $FunctionalProvider<
          LocationRepository,
          LocationRepository,
          LocationRepository
        >
    with $Provider<LocationRepository> {
  LocationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'locationRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$locationRepositoryHash();

  @$internal
  @override
  $ProviderElement<LocationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LocationRepository create(Ref ref) {
    return locationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocationRepository>(value),
    );
  }
}

String _$locationRepositoryHash() =>
    r'b9e80badfab01e8d16dcd0545b18cb36ec2eacb8';

/// Position de l'utilisateur. `ref.invalidate` relance la demande
/// (bouton « Réessayer » ou « Ma position »).

@ProviderFor(currentPosition)
final currentPositionProvider = CurrentPositionProvider._();

/// Position de l'utilisateur. `ref.invalidate` relance la demande
/// (bouton « Réessayer » ou « Ma position »).

final class CurrentPositionProvider
    extends
        $FunctionalProvider<
          AsyncValue<GeoPosition>,
          GeoPosition,
          FutureOr<GeoPosition>
        >
    with $FutureModifier<GeoPosition>, $FutureProvider<GeoPosition> {
  /// Position de l'utilisateur. `ref.invalidate` relance la demande
  /// (bouton « Réessayer » ou « Ma position »).
  CurrentPositionProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'currentPositionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentPositionHash();

  @$internal
  @override
  $FutureProviderElement<GeoPosition> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<GeoPosition> create(Ref ref) {
    return currentPosition(ref);
  }
}

String _$currentPositionHash() => r'29fbebf7a76e807ce26bb4d96ecb968f72a60b8f';

/// Rayon de recherche choisi par l'utilisateur.

@ProviderFor(MapRadius)
final mapRadiusProvider = MapRadiusProvider._();

/// Rayon de recherche choisi par l'utilisateur.
final class MapRadiusProvider extends $NotifierProvider<MapRadius, double?> {
  /// Rayon de recherche choisi par l'utilisateur.
  MapRadiusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mapRadiusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mapRadiusHash();

  @$internal
  @override
  MapRadius create() => MapRadius();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(double? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<double?>(value),
    );
  }
}

String _$mapRadiusHash() => r'0ae932f5e92d7dd92b5d041fc5f4a7edd5780b8e';

/// Rayon de recherche choisi par l'utilisateur.

abstract class _$MapRadius extends $Notifier<double?> {
  double? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<double?, double?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<double?, double?>,
              double?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Spots affichés sur la carte : filtrés par distance si la position est
/// connue, sinon tous les spots (la carte reste utilisable sans GPS).
///
/// Remarque : Firestore ne sait pas faire de requête « dans un rayon ».
/// On filtre donc côté client les spots récents ; à grande échelle, on
/// indexerait les spots par geohash pour filtrer côté serveur.

@ProviderFor(nearbySpots)
final nearbySpotsProvider = NearbySpotsProvider._();

/// Spots affichés sur la carte : filtrés par distance si la position est
/// connue, sinon tous les spots (la carte reste utilisable sans GPS).
///
/// Remarque : Firestore ne sait pas faire de requête « dans un rayon ».
/// On filtre donc côté client les spots récents ; à grande échelle, on
/// indexerait les spots par geohash pour filtrer côté serveur.

final class NearbySpotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<NearbySpot>>,
          List<NearbySpot>,
          FutureOr<List<NearbySpot>>
        >
    with $FutureModifier<List<NearbySpot>>, $FutureProvider<List<NearbySpot>> {
  /// Spots affichés sur la carte : filtrés par distance si la position est
  /// connue, sinon tous les spots (la carte reste utilisable sans GPS).
  ///
  /// Remarque : Firestore ne sait pas faire de requête « dans un rayon ».
  /// On filtre donc côté client les spots récents ; à grande échelle, on
  /// indexerait les spots par geohash pour filtrer côté serveur.
  NearbySpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nearbySpotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nearbySpotsHash();

  @$internal
  @override
  $FutureProviderElement<List<NearbySpot>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<NearbySpot>> create(Ref ref) {
    return nearbySpots(ref);
  }
}

String _$nearbySpotsHash() => r'032b26bbd61d577bfe68a099dfdfdb8fbc26a123';
