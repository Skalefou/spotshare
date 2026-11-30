// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rate_spot_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Publication de l'avis (note + commentaire facultatif) sur [spotId].

@ProviderFor(RateSpotController)
final rateSpotControllerProvider = RateSpotControllerFamily._();

/// Publication de l'avis (note + commentaire facultatif) sur [spotId].
final class RateSpotControllerProvider
    extends $AsyncNotifierProvider<RateSpotController, void> {
  /// Publication de l'avis (note + commentaire facultatif) sur [spotId].
  RateSpotControllerProvider._({
    required RateSpotControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'rateSpotControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$rateSpotControllerHash();

  @override
  String toString() {
    return r'rateSpotControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  RateSpotController create() => RateSpotController();

  @override
  bool operator ==(Object other) {
    return other is RateSpotControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$rateSpotControllerHash() =>
    r'1b6426a1766ac4b9a80a8d278cc6cfe4e0299c37';

/// Publication de l'avis (note + commentaire facultatif) sur [spotId].

final class RateSpotControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          RateSpotController,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  RateSpotControllerFamily._()
    : super(
        retry: null,
        name: r'rateSpotControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Publication de l'avis (note + commentaire facultatif) sur [spotId].

  RateSpotControllerProvider call(String spotId) =>
      RateSpotControllerProvider._(argument: spotId, from: this);

  @override
  String toString() => r'rateSpotControllerProvider';
}

/// Publication de l'avis (note + commentaire facultatif) sur [spotId].

abstract class _$RateSpotController extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String;
  String get spotId => _$args;

  FutureOr<void> build(String spotId);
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
