// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'social_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ids des spots favoris de l'utilisateur connecté.

@ProviderFor(favoriteSpotIds)
final favoriteSpotIdsProvider = FavoriteSpotIdsProvider._();

/// Ids des spots favoris de l'utilisateur connecté.

final class FavoriteSpotIdsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Set<String>>,
          Set<String>,
          Stream<Set<String>>
        >
    with $FutureModifier<Set<String>>, $StreamProvider<Set<String>> {
  /// Ids des spots favoris de l'utilisateur connecté.
  FavoriteSpotIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteSpotIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteSpotIdsHash();

  @$internal
  @override
  $StreamProviderElement<Set<String>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Set<String>> create(Ref ref) {
    return favoriteSpotIds(ref);
  }
}

String _$favoriteSpotIdsHash() => r'8100e7c1625b98fda49757118c9b0a245b6e4ee6';

/// `true` si [spotId] est en favori.
///
/// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
/// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
/// pas les autres cartes ni la page.

@ProviderFor(isFavorite)
final isFavoriteProvider = IsFavoriteFamily._();

/// `true` si [spotId] est en favori.
///
/// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
/// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
/// pas les autres cartes ni la page.

final class IsFavoriteProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// `true` si [spotId] est en favori.
  ///
  /// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
  /// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
  /// pas les autres cartes ni la page.
  IsFavoriteProvider._({
    required IsFavoriteFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'isFavoriteProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$isFavoriteHash();

  @override
  String toString() {
    return r'isFavoriteProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    final argument = this.argument as String;
    return isFavorite(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is IsFavoriteProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$isFavoriteHash() => r'31e2c0e85d0196a014a01b226d34495a8db7f53c';

/// `true` si [spotId] est en favori.
///
/// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
/// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
/// pas les autres cartes ni la page.

final class IsFavoriteFamily extends $Family
    with $FunctionalFamilyOverride<bool, String> {
  IsFavoriteFamily._()
    : super(
        retry: null,
        name: r'isFavoriteProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// `true` si [spotId] est en favori.
  ///
  /// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
  /// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
  /// pas les autres cartes ni la page.

  IsFavoriteProvider call(String spotId) =>
      IsFavoriteProvider._(argument: spotId, from: this);

  @override
  String toString() => r'isFavoriteProvider';
}

/// Spots favoris de l'utilisateur connecté, du plus récent au plus ancien.
///
/// Firestore ne stocke que les ids des favoris : chaque spot est lu avec
/// [spotDetailsProvider], donc aussi disponible hors-ligne. Un favori dont
/// le spot a été supprimé, ou qui n'a pas pu être lu, est ignoré.
///
/// Les favoris déjà lus restent affichés pendant la lecture des autres :
/// en ajouter un ne remplace pas toute la liste par un chargement.

@ProviderFor(favoriteSpots)
final favoriteSpotsProvider = FavoriteSpotsProvider._();

/// Spots favoris de l'utilisateur connecté, du plus récent au plus ancien.
///
/// Firestore ne stocke que les ids des favoris : chaque spot est lu avec
/// [spotDetailsProvider], donc aussi disponible hors-ligne. Un favori dont
/// le spot a été supprimé, ou qui n'a pas pu être lu, est ignoré.
///
/// Les favoris déjà lus restent affichés pendant la lecture des autres :
/// en ajouter un ne remplace pas toute la liste par un chargement.

final class FavoriteSpotsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Spot>>,
          AsyncValue<List<Spot>>,
          AsyncValue<List<Spot>>
        >
    with $Provider<AsyncValue<List<Spot>>> {
  /// Spots favoris de l'utilisateur connecté, du plus récent au plus ancien.
  ///
  /// Firestore ne stocke que les ids des favoris : chaque spot est lu avec
  /// [spotDetailsProvider], donc aussi disponible hors-ligne. Un favori dont
  /// le spot a été supprimé, ou qui n'a pas pu être lu, est ignoré.
  ///
  /// Les favoris déjà lus restent affichés pendant la lecture des autres :
  /// en ajouter un ne remplace pas toute la liste par un chargement.
  FavoriteSpotsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteSpotsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteSpotsHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<Spot>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<Spot>> create(Ref ref) {
    return favoriteSpots(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<Spot>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<Spot>>>(value),
    );
  }
}

String _$favoriteSpotsHash() => r'34949835aaf63ecab68398730914db7a66126ae5';

@ProviderFor(spotComments)
final spotCommentsProvider = SpotCommentsFamily._();

final class SpotCommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Comment>>,
          List<Comment>,
          Stream<List<Comment>>
        >
    with $FutureModifier<List<Comment>>, $StreamProvider<List<Comment>> {
  SpotCommentsProvider._({
    required SpotCommentsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'spotCommentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$spotCommentsHash();

  @override
  String toString() {
    return r'spotCommentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Comment>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Comment>> create(Ref ref) {
    final argument = this.argument as String;
    return spotComments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SpotCommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$spotCommentsHash() => r'0c54334c8ccfdd19d87c158d7744806c2ac4b0f4';

final class SpotCommentsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Comment>>, String> {
  SpotCommentsFamily._()
    : super(
        retry: null,
        name: r'spotCommentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SpotCommentsProvider call(String spotId) =>
      SpotCommentsProvider._(argument: spotId, from: this);

  @override
  String toString() => r'spotCommentsProvider';
}

@ProviderFor(toggleFavorite)
final toggleFavoriteProvider = ToggleFavoriteProvider._();

final class ToggleFavoriteProvider
    extends $FunctionalProvider<ToggleFavorite, ToggleFavorite, ToggleFavorite>
    with $Provider<ToggleFavorite> {
  ToggleFavoriteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleFavoriteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleFavoriteHash();

  @$internal
  @override
  $ProviderElement<ToggleFavorite> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ToggleFavorite create(Ref ref) {
    return toggleFavorite(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ToggleFavorite value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ToggleFavorite>(value),
    );
  }
}

String _$toggleFavoriteHash() => r'c9b63cb83fb433cff54cc66e289a69ccef8f6e5d';

@ProviderFor(addComment)
final addCommentProvider = AddCommentProvider._();

final class AddCommentProvider
    extends $FunctionalProvider<AddComment, AddComment, AddComment>
    with $Provider<AddComment> {
  AddCommentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addCommentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addCommentHash();

  @$internal
  @override
  $ProviderElement<AddComment> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AddComment create(Ref ref) {
    return addComment(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddComment value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddComment>(value),
    );
  }
}

String _$addCommentHash() => r'fe784e64dcdd295f9315440853e535340783cf5f';

@ProviderFor(shareSpot)
final shareSpotProvider = ShareSpotProvider._();

final class ShareSpotProvider
    extends $FunctionalProvider<ShareSpot, ShareSpot, ShareSpot>
    with $Provider<ShareSpot> {
  ShareSpotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'shareSpotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$shareSpotHash();

  @$internal
  @override
  $ProviderElement<ShareSpot> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ShareSpot create(Ref ref) {
    return shareSpot(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ShareSpot value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ShareSpot>(value),
    );
  }
}

String _$shareSpotHash() => r'55eeaa51a49da2a5a09e964b73abf06629f0d88d';
