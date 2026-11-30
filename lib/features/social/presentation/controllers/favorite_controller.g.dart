// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
/// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
/// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.

@ProviderFor(FavoriteController)
final favoriteControllerProvider = FavoriteControllerFamily._();

/// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
/// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
/// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.
final class FavoriteControllerProvider
    extends $AsyncNotifierProvider<FavoriteController, void> {
  /// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
  /// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
  /// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.
  FavoriteControllerProvider._({
    required FavoriteControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'favoriteControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$favoriteControllerHash();

  @override
  String toString() {
    return r'favoriteControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FavoriteController create() => FavoriteController();

  @override
  bool operator ==(Object other) {
    return other is FavoriteControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$favoriteControllerHash() =>
    r'6943f0ce0e759851a60a216a294a3ebfe292fdfa';

/// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
/// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
/// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.

final class FavoriteControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          FavoriteController,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  FavoriteControllerFamily._()
    : super(
        retry: null,
        name: r'favoriteControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
  /// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
  /// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.

  FavoriteControllerProvider call(String spotId) =>
      FavoriteControllerProvider._(argument: spotId, from: this);

  @override
  String toString() => r'favoriteControllerProvider';
}

/// Bascule du favori d'un spot. L'état `AsyncValue<void>` ne sert qu'à
/// remonter une éventuelle erreur : l'affichage du cœur, lui, vient de
/// [isFavoriteProvider], mis à jour instantanément par le cache Firestore.

abstract class _$FavoriteController extends $AsyncNotifier<void> {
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
