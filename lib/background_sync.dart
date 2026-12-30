import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workmanager/workmanager.dart';

import 'features/auth/presentation/auth_providers.dart';
import 'features/spots/data/spot_data_providers.dart';
import 'features/spots/domain/pending_spot.dart';
import 'features/spots/presentation/sync/pending_spots_providers.dart';
import 'firebase_options.dart';

/// Point d'entrée de la tâche de fond : un second `main()`, sans interface.
///
/// Le système le lance dans un isolate séparé, qui ne partage aucune
/// mémoire avec l'application : Firebase et les providers sont à recréer.
/// `vm:entry-point` empêche le compilateur de supprimer cette fonction, que
/// le code Dart n'appelle jamais directement.
@pragma('vm:entry-point')
void backgroundSyncDispatcher() {
  Workmanager().executeTask((_, _) async {
    WidgetsFlutterBinding.ensureInitialized();
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    final container = ProviderContainer();
    try {
      return await syncInBackground(container);
    } finally {
      container.dispose();
    }
  });
}

/// Publie les spots en attente. `false` s'il en reste (coupure réseau) :
/// Android relancera alors la tâche plus tard.
Future<bool> syncInBackground(ProviderContainer container) async {
  // Avec un écouteur : sans lui, Riverpod mettrait le provider en pause.
  final user = await container
      .listen(authStateProvider.future, (_, _) {})
      .read();
  if (user == null) return true;
  await container.read(syncPendingSpotsProvider)(user.uid);
  final remaining = await container
      .read(pendingSpotRepositoryProvider)
      .getPending(user.uid);
  return remaining.every((p) => p.status == PendingSpotStatus.failed);
}
