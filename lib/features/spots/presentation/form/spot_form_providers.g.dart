// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_form_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(saveSpot)
final saveSpotProvider = SaveSpotProvider._();

final class SaveSpotProvider
    extends $FunctionalProvider<SaveSpot, SaveSpot, SaveSpot>
    with $Provider<SaveSpot> {
  SaveSpotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveSpotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveSpotHash();

  @$internal
  @override
  $ProviderElement<SaveSpot> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SaveSpot create(Ref ref) {
    return saveSpot(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveSpot value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveSpot>(value),
    );
  }
}

String _$saveSpotHash() => r'd28e6adee31bf0cd68f25be4d816d9565cfa096a';

/// Résultats de recherche d'adresse pour [query] (une instance par texte
/// saisi, libérée automatiquement quand la feuille se ferme).

@ProviderFor(addressSearch)
final addressSearchProvider = AddressSearchFamily._();

/// Résultats de recherche d'adresse pour [query] (une instance par texte
/// saisi, libérée automatiquement quand la feuille se ferme).

final class AddressSearchProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Place>>,
          List<Place>,
          FutureOr<List<Place>>
        >
    with $FutureModifier<List<Place>>, $FutureProvider<List<Place>> {
  /// Résultats de recherche d'adresse pour [query] (une instance par texte
  /// saisi, libérée automatiquement quand la feuille se ferme).
  AddressSearchProvider._({
    required AddressSearchFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'addressSearchProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addressSearchHash();

  @override
  String toString() {
    return r'addressSearchProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Place>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Place>> create(Ref ref) {
    final argument = this.argument as String;
    return addressSearch(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AddressSearchProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addressSearchHash() => r'a2bd4dbb15068f334d3037b2b810afebd8ca0670';

/// Résultats de recherche d'adresse pour [query] (une instance par texte
/// saisi, libérée automatiquement quand la feuille se ferme).

final class AddressSearchFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Place>>, String> {
  AddressSearchFamily._()
    : super(
        retry: null,
        name: r'addressSearchProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Résultats de recherche d'adresse pour [query] (une instance par texte
  /// saisi, libérée automatiquement quand la feuille se ferme).

  AddressSearchProvider call(String query) =>
      AddressSearchProvider._(argument: query, from: this);

  @override
  String toString() => r'addressSearchProvider';
}

/// Enregistrement du formulaire (création si [spotId] est `null`).

@ProviderFor(SaveSpotController)
final saveSpotControllerProvider = SaveSpotControllerFamily._();

/// Enregistrement du formulaire (création si [spotId] est `null`).
final class SaveSpotControllerProvider
    extends $AsyncNotifierProvider<SaveSpotController, void> {
  /// Enregistrement du formulaire (création si [spotId] est `null`).
  SaveSpotControllerProvider._({
    required SaveSpotControllerFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'saveSpotControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saveSpotControllerHash();

  @override
  String toString() {
    return r'saveSpotControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  SaveSpotController create() => SaveSpotController();

  @override
  bool operator ==(Object other) {
    return other is SaveSpotControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saveSpotControllerHash() =>
    r'84070b008e9a6bd8c8819d1b3981723a5b3568e6';

/// Enregistrement du formulaire (création si [spotId] est `null`).

final class SaveSpotControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          SaveSpotController,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String?
        > {
  SaveSpotControllerFamily._()
    : super(
        retry: null,
        name: r'saveSpotControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Enregistrement du formulaire (création si [spotId] est `null`).

  SaveSpotControllerProvider call(String? spotId) =>
      SaveSpotControllerProvider._(argument: spotId, from: this);

  @override
  String toString() => r'saveSpotControllerProvider';
}

/// Enregistrement du formulaire (création si [spotId] est `null`).

abstract class _$SaveSpotController extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String?;
  String? get spotId => _$args;

  FutureOr<void> build(String? spotId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
