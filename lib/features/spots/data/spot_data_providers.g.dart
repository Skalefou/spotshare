// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(spotRepository)
final spotRepositoryProvider = SpotRepositoryProvider._();

final class SpotRepositoryProvider
    extends $FunctionalProvider<SpotRepository, SpotRepository, SpotRepository>
    with $Provider<SpotRepository> {
  SpotRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spotRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spotRepositoryHash();

  @$internal
  @override
  $ProviderElement<SpotRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SpotRepository create(Ref ref) {
    return spotRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SpotRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SpotRepository>(value),
    );
  }
}

String _$spotRepositoryHash() => r'8c974a24fe683a4c1548b7f7dd609198b59c0861';

/// Outil de développement (mode debug uniquement).

@ProviderFor(demoSpotSeeder)
final demoSpotSeederProvider = DemoSpotSeederProvider._();

/// Outil de développement (mode debug uniquement).

final class DemoSpotSeederProvider
    extends $FunctionalProvider<DemoSpotSeeder, DemoSpotSeeder, DemoSpotSeeder>
    with $Provider<DemoSpotSeeder> {
  /// Outil de développement (mode debug uniquement).
  DemoSpotSeederProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'demoSpotSeederProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$demoSpotSeederHash();

  @$internal
  @override
  $ProviderElement<DemoSpotSeeder> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DemoSpotSeeder create(Ref ref) {
    return demoSpotSeeder(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DemoSpotSeeder value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DemoSpotSeeder>(value),
    );
  }
}

String _$demoSpotSeederHash() => r'4654caf8342d63a50b183ca754c1225cb8d3c0a6';

@ProviderFor(photoStorageRepository)
final photoStorageRepositoryProvider = PhotoStorageRepositoryProvider._();

final class PhotoStorageRepositoryProvider
    extends
        $FunctionalProvider<
          PhotoStorageRepository,
          PhotoStorageRepository,
          PhotoStorageRepository
        >
    with $Provider<PhotoStorageRepository> {
  PhotoStorageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoStorageRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoStorageRepositoryHash();

  @$internal
  @override
  $ProviderElement<PhotoStorageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PhotoStorageRepository create(Ref ref) {
    return photoStorageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoStorageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoStorageRepository>(value),
    );
  }
}

String _$photoStorageRepositoryHash() =>
    r'aef2b3a0146409baf1984402c4c2709ce9057b23';

@ProviderFor(pendingSpotRepository)
final pendingSpotRepositoryProvider = PendingSpotRepositoryProvider._();

final class PendingSpotRepositoryProvider
    extends
        $FunctionalProvider<
          PendingSpotRepository,
          PendingSpotRepository,
          PendingSpotRepository
        >
    with $Provider<PendingSpotRepository> {
  PendingSpotRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingSpotRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingSpotRepositoryHash();

  @$internal
  @override
  $ProviderElement<PendingSpotRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PendingSpotRepository create(Ref ref) {
    return pendingSpotRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PendingSpotRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PendingSpotRepository>(value),
    );
  }
}

String _$pendingSpotRepositoryHash() =>
    r'20464da4f7b4de636d60fa35230db2da9c56c861';

/// Fourni dans `main.dart`, comme `sharedPreferencesProvider` : il a besoin
/// du point d'entrée de la tâche de fond.

@ProviderFor(backgroundSyncScheduler)
final backgroundSyncSchedulerProvider = BackgroundSyncSchedulerProvider._();

/// Fourni dans `main.dart`, comme `sharedPreferencesProvider` : il a besoin
/// du point d'entrée de la tâche de fond.

final class BackgroundSyncSchedulerProvider
    extends
        $FunctionalProvider<
          BackgroundSyncScheduler,
          BackgroundSyncScheduler,
          BackgroundSyncScheduler
        >
    with $Provider<BackgroundSyncScheduler> {
  /// Fourni dans `main.dart`, comme `sharedPreferencesProvider` : il a besoin
  /// du point d'entrée de la tâche de fond.
  BackgroundSyncSchedulerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backgroundSyncSchedulerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backgroundSyncSchedulerHash();

  @$internal
  @override
  $ProviderElement<BackgroundSyncScheduler> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BackgroundSyncScheduler create(Ref ref) {
    return backgroundSyncScheduler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BackgroundSyncScheduler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BackgroundSyncScheduler>(value),
    );
  }
}

String _$backgroundSyncSchedulerHash() =>
    r'60a07b0ec2c08abe34d3769aaa23eb3a799125b2';

@ProviderFor(geocodingRepository)
final geocodingRepositoryProvider = GeocodingRepositoryProvider._();

final class GeocodingRepositoryProvider
    extends
        $FunctionalProvider<
          GeocodingRepository,
          GeocodingRepository,
          GeocodingRepository
        >
    with $Provider<GeocodingRepository> {
  GeocodingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geocodingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geocodingRepositoryHash();

  @$internal
  @override
  $ProviderElement<GeocodingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeocodingRepository create(Ref ref) {
    return geocodingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeocodingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeocodingRepository>(value),
    );
  }
}

String _$geocodingRepositoryHash() =>
    r'ea4d2c24c7a34cf9784c8dd7f21de04a72b36c16';

@ProviderFor(photoPicker)
final photoPickerProvider = PhotoPickerProvider._();

final class PhotoPickerProvider
    extends $FunctionalProvider<PhotoPicker, PhotoPicker, PhotoPicker>
    with $Provider<PhotoPicker> {
  PhotoPickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoPickerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoPickerHash();

  @$internal
  @override
  $ProviderElement<PhotoPicker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhotoPicker create(Ref ref) {
    return photoPicker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoPicker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoPicker>(value),
    );
  }
}

String _$photoPickerHash() => r'b71d30bec047cf99e031ecba15124a094c433ac0';
