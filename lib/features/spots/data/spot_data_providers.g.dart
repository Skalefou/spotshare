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

String _$spotRepositoryHash() => r'620c5e140ed7cc3765c939960d97f272c174575e';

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
