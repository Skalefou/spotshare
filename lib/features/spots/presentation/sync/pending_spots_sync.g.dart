// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pending_spots_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Synchronisation automatique des spots en attente.
///
/// [build] est relancé par Riverpod à chaque changement de ce qu'il
/// observe (`watch`). Une synchronisation démarre donc :
/// - au lancement de l'application et à la connexion de l'utilisateur ;
/// - dès que le réseau revient ;
/// - quand l'application repasse au premier plan (le système ne signale
///   pas les changements de réseau à une application en arrière-plan).
///
/// L'état est `AsyncLoading` pendant l'envoi : l'interface s'en sert pour
/// afficher la progression.

@ProviderFor(PendingSpotsSync)
final pendingSpotsSyncProvider = PendingSpotsSyncProvider._();

/// Synchronisation automatique des spots en attente.
///
/// [build] est relancé par Riverpod à chaque changement de ce qu'il
/// observe (`watch`). Une synchronisation démarre donc :
/// - au lancement de l'application et à la connexion de l'utilisateur ;
/// - dès que le réseau revient ;
/// - quand l'application repasse au premier plan (le système ne signale
///   pas les changements de réseau à une application en arrière-plan).
///
/// L'état est `AsyncLoading` pendant l'envoi : l'interface s'en sert pour
/// afficher la progression.
final class PendingSpotsSyncProvider
    extends $AsyncNotifierProvider<PendingSpotsSync, void> {
  /// Synchronisation automatique des spots en attente.
  ///
  /// [build] est relancé par Riverpod à chaque changement de ce qu'il
  /// observe (`watch`). Une synchronisation démarre donc :
  /// - au lancement de l'application et à la connexion de l'utilisateur ;
  /// - dès que le réseau revient ;
  /// - quand l'application repasse au premier plan (le système ne signale
  ///   pas les changements de réseau à une application en arrière-plan).
  ///
  /// L'état est `AsyncLoading` pendant l'envoi : l'interface s'en sert pour
  /// afficher la progression.
  PendingSpotsSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pendingSpotsSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pendingSpotsSyncHash();

  @$internal
  @override
  PendingSpotsSync create() => PendingSpotsSync();
}

String _$pendingSpotsSyncHash() => r'8b6ef902789766a04cb4ca9e360b8418a96a115d';

/// Synchronisation automatique des spots en attente.
///
/// [build] est relancé par Riverpod à chaque changement de ce qu'il
/// observe (`watch`). Une synchronisation démarre donc :
/// - au lancement de l'application et à la connexion de l'utilisateur ;
/// - dès que le réseau revient ;
/// - quand l'application repasse au premier plan (le système ne signale
///   pas les changements de réseau à une application en arrière-plan).
///
/// L'état est `AsyncLoading` pendant l'envoi : l'interface s'en sert pour
/// afficher la progression.

abstract class _$PendingSpotsSync extends $AsyncNotifier<void> {
  FutureOr<void> build();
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
    return element.handleCreate(ref, build);
  }
}
