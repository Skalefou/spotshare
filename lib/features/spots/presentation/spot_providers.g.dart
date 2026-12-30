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

/// Spots créés par l'utilisateur connecté.

@ProviderFor(mySpots)
final mySpotsProvider = MySpotsProvider._();

/// Spots créés par l'utilisateur connecté.

final class MySpotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Spot>>,
          List<Spot>,
          Stream<List<Spot>>
        >
    with $FutureModifier<List<Spot>>, $StreamProvider<List<Spot>> {
  /// Spots créés par l'utilisateur connecté.
  MySpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mySpotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mySpotsHash();

  @$internal
  @override
  $StreamProviderElement<List<Spot>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Spot>> create(Ref ref) {
    return mySpots(ref);
  }
}

String _$mySpotsHash() => r'b1a1db451928b574f0481e4ea6fd37438fae8034';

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

/// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).

@ProviderFor(myReview)
final myReviewProvider = MyReviewFamily._();

/// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).

final class MyReviewProvider
    extends $FunctionalProvider<AsyncValue<Review?>, Review?, Stream<Review?>>
    with $FutureModifier<Review?>, $StreamProvider<Review?> {
  /// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).
  MyReviewProvider._({
    required MyReviewFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'myReviewProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myReviewHash();

  @override
  String toString() {
    return r'myReviewProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Review?> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<Review?> create(Ref ref) {
    final argument = this.argument as String;
    return myReview(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MyReviewProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myReviewHash() => r'085f2ac6de68d29d319201b271bf7cd93a738bb3';

/// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).

final class MyReviewFamily extends $Family
    with $FunctionalFamilyOverride<Stream<Review?>, String> {
  MyReviewFamily._()
    : super(
        retry: null,
        name: r'myReviewProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).

  MyReviewProvider call(String spotId) =>
      MyReviewProvider._(argument: spotId, from: this);

  @override
  String toString() => r'myReviewProvider';
}

@ProviderFor(submitReview)
final submitReviewProvider = SubmitReviewProvider._();

final class SubmitReviewProvider
    extends $FunctionalProvider<SubmitReview, SubmitReview, SubmitReview>
    with $Provider<SubmitReview> {
  SubmitReviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitReviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitReviewHash();

  @$internal
  @override
  $ProviderElement<SubmitReview> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SubmitReview create(Ref ref) {
    return submitReview(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitReview value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitReview>(value),
    );
  }
}

String _$submitReviewHash() => r'82ab8f93da8e9b06d50f1c68bae58451ac163bf9';
