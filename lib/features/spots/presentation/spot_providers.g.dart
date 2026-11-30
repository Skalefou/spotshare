// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spot_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(recentSpots)
final recentSpotsProvider = RecentSpotsProvider._();

final class RecentSpotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Spot>>,
          List<Spot>,
          Stream<List<Spot>>
        >
    with $FutureModifier<List<Spot>>, $StreamProvider<List<Spot>> {
  RecentSpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentSpotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentSpotsHash();

  @$internal
  @override
  $StreamProviderElement<List<Spot>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Spot>> create(Ref ref) {
    return recentSpots(ref);
  }
}

String _$recentSpotsHash() => r'8910dbf8be0019c6ef0dfc9dbfc4b85ffd51fe97';

/// Provider « family » : une instance par `spotId`, libérée
/// automatiquement quand plus aucun écran ne l'écoute (autoDispose).

@ProviderFor(spotDetails)
final spotDetailsProvider = SpotDetailsFamily._();

/// Provider « family » : une instance par `spotId`, libérée
/// automatiquement quand plus aucun écran ne l'écoute (autoDispose).

final class SpotDetailsProvider
    extends $FunctionalProvider<AsyncValue<Spot?>, Spot?, Stream<Spot?>>
    with $FutureModifier<Spot?>, $StreamProvider<Spot?> {
  /// Provider « family » : une instance par `spotId`, libérée
  /// automatiquement quand plus aucun écran ne l'écoute (autoDispose).
  SpotDetailsProvider._({
    required SpotDetailsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'spotDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$spotDetailsHash();

  @override
  String toString() {
    return r'spotDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Spot?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Spot?> create(Ref ref) {
    final argument = this.argument as String;
    return spotDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpotDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$spotDetailsHash() => r'debe78b3473e2961a4bb5f98eb61de48d8712f44';

/// Provider « family » : une instance par `spotId`, libérée
/// automatiquement quand plus aucun écran ne l'écoute (autoDispose).

final class SpotDetailsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Spot?>, String> {
  SpotDetailsFamily._()
    : super(
        retry: null,
        name: r'spotDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Provider « family » : une instance par `spotId`, libérée
  /// automatiquement quand plus aucun écran ne l'écoute (autoDispose).

  SpotDetailsProvider call(String spotId) =>
      SpotDetailsProvider._(argument: spotId, from: this);

  @override
  String toString() => r'spotDetailsProvider';
}

/// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
/// des avis, pas toute la fiche.

@ProviderFor(spotReviews)
final spotReviewsProvider = SpotReviewsFamily._();

/// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
/// des avis, pas toute la fiche.

final class SpotReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Review>>,
          List<Review>,
          Stream<List<Review>>
        >
    with $FutureModifier<List<Review>>, $StreamProvider<List<Review>> {
  /// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
  /// des avis, pas toute la fiche.
  SpotReviewsProvider._({
    required SpotReviewsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'spotReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$spotReviewsHash();

  @override
  String toString() {
    return r'spotReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Review>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Review>> create(Ref ref) {
    final argument = this.argument as String;
    return spotReviews(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpotReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$spotReviewsHash() => r'0fb47a5cd6a20a83037b22580ffcf0eec7fcbc05';

/// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
/// des avis, pas toute la fiche.

final class SpotReviewsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Review>>, String> {
  SpotReviewsFamily._()
    : super(
        retry: null,
        name: r'spotReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
  /// des avis, pas toute la fiche.

  SpotReviewsProvider call(String spotId) =>
      SpotReviewsProvider._(argument: spotId, from: this);

  @override
  String toString() => r'spotReviewsProvider';
}
