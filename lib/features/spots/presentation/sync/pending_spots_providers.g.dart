// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_spots_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `keepAlive` obligatoire : c'est cette instance unique qui empêche deux
/// envois simultanés du même spot.

@ProviderFor(syncPendingSpots)
final syncPendingSpotsProvider = SyncPendingSpotsProvider._();

/// `keepAlive` obligatoire : c'est cette instance unique qui empêche deux
/// envois simultanés du même spot.

final class SyncPendingSpotsProvider
    extends
        $FunctionalProvider<
          SyncPendingSpots,
          SyncPendingSpots,
          SyncPendingSpots
        >
    with $Provider<SyncPendingSpots> {
  /// `keepAlive` obligatoire : c'est cette instance unique qui empêche deux
  /// envois simultanés du même spot.
  SyncPendingSpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncPendingSpotsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncPendingSpotsHash();

  @$internal
  @override
  $ProviderElement<SyncPendingSpots> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncPendingSpots create(Ref ref) {
    return syncPendingSpots(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncPendingSpots value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncPendingSpots>(value),
    );
  }
}

String _$syncPendingSpotsHash() => r'c092501c6983a0e63e6169776235e00759d7d03d';

/// Spots de l'utilisateur connecté qui attendent d'être publiés.

@ProviderFor(pendingSpots)
final pendingSpotsProvider = PendingSpotsProvider._();

/// Spots de l'utilisateur connecté qui attendent d'être publiés.

final class PendingSpotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PendingSpot>>,
          List<PendingSpot>,
          Stream<List<PendingSpot>>
        >
    with
        $FutureModifier<List<PendingSpot>>,
        $StreamProvider<List<PendingSpot>> {
  /// Spots de l'utilisateur connecté qui attendent d'être publiés.
  PendingSpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingSpotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingSpotsHash();

  @$internal
  @override
  $StreamProviderElement<List<PendingSpot>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<PendingSpot>> create(Ref ref) {
    return pendingSpots(ref);
  }
}

String _$pendingSpotsHash() => r'22c54933ef1f67ae42f8e977562d4482548a6a7b';
