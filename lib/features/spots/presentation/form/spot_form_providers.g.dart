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

String _$saveSpotHash() => r'ca7ce59bfa2db83327274ab922b4f520984b3b85';

/// Spot à modifier, ou `null` s'il n'existe pas (ou plus).

@ProviderFor(spotEdit)
final spotEditProvider = SpotEditFamily._();

/// Spot à modifier, ou `null` s'il n'existe pas (ou plus).

final class SpotEditProvider
    extends
        $FunctionalProvider<
          AsyncValue<SpotEdit?>,
          SpotEdit?,
          FutureOr<SpotEdit?>
        >
    with $FutureModifier<SpotEdit?>, $FutureProvider<SpotEdit?> {
  /// Spot à modifier, ou `null` s'il n'existe pas (ou plus).
  SpotEditProvider._({
    required SpotEditFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'spotEditProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$spotEditHash();

  @override
  String toString() {
    return r'spotEditProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SpotEdit?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<SpotEdit?> create(Ref ref) {
    final argument = this.argument as String;
    return spotEdit(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpotEditProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$spotEditHash() => r'e24ef21b9adea9cba6b1ad6706c30d8ffe21b108';

/// Spot à modifier, ou `null` s'il n'existe pas (ou plus).

final class SpotEditFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SpotEdit?>, String> {
  SpotEditFamily._()
    : super(
        retry: null,
        name: r'spotEditProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Spot à modifier, ou `null` s'il n'existe pas (ou plus).

  SpotEditProvider call(String spotId) =>
      SpotEditProvider._(argument: spotId, from: this);

  @override
  String toString() => r'spotEditProvider';
}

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
    r'1996afbb69a6b2432f213c572f7b80777970b24d';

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
