import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../auth/presentation/auth_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/pending_spot.dart';
import '../../domain/usecases/sync_pending_spots.dart';

part 'pending_spots_providers.g.dart';

/// `keepAlive` obligatoire : c'est cette instance unique qui empêche deux
/// envois simultanés du même spot.
@Riverpod(keepAlive: true)
SyncPendingSpots syncPendingSpots(Ref ref) => SyncPendingSpots(
  ref.watch(pendingSpotRepositoryProvider),
  ref.watch(spotRepositoryProvider),
  ref.watch(photoStorageRepositoryProvider),
);

/// Spots de l'utilisateur connecté qui attendent d'être publiés.
@riverpod
Stream<List<PendingSpot>> pendingSpots(Ref ref) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(const []);
  return ref.watch(pendingSpotRepositoryProvider).watchPending(uid);
}
