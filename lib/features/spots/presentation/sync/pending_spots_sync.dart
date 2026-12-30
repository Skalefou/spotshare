import 'package:flutter/widgets.dart' show AppLifecycleListener;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/connectivity/connectivity_providers.dart';
import '../../../auth/presentation/auth_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/pending_spot.dart';
import 'pending_spots_providers.dart';

part 'pending_spots_sync.g.dart';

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
@Riverpod(keepAlive: true)
class PendingSpotsSync extends _$PendingSpotsSync {
  @override
  Future<void> build() async {
    final lifecycle = AppLifecycleListener(onResume: ref.invalidateSelf);
    ref.onDispose(lifecycle.dispose);

    final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
    final isOnline = ref.watch(
      isOnlineProvider.select((status) => status.value ?? false),
    );
    if (uid == null || !isOnline) return;
    await ref.watch(syncPendingSpotsProvider)(uid);
  }

  /// Remet un spot refusé dans la file et relance l'envoi.
  Future<void> retry(String spotId) async {
    await ref
        .read(pendingSpotRepositoryProvider)
        .setStatus(spotId, PendingSpotStatus.waiting);
    ref.invalidateSelf();
  }

  /// Abandonne un spot : il est supprimé de l'appareil, photos comprises.
  Future<void> discard(String spotId) =>
      ref.read(pendingSpotRepositoryProvider).remove(spotId);
}
