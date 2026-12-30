import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../domain/background_sync_scheduler.dart';

/// [BackgroundSyncScheduler] : WorkManager sur Android, BGTaskScheduler
/// sur iOS.
class WorkmanagerSyncScheduler implements BackgroundSyncScheduler {
  const WorkmanagerSyncScheduler(this._dispatcher);

  /// Déclaré aussi dans `Info.plist` et `AppDelegate.swift`.
  static const String taskName = 'com.esgi.spotshare.sync';

  /// Fonction exécutée par la tâche (voir `background_sync.dart`).
  final void Function() _dispatcher;

  @override
  Future<void> schedule() async {
    final workmanager = Workmanager();
    await workmanager.initialize(_dispatcher);
    final whenConnected = Constraints(networkType: NetworkType.connected);
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      // Sur iOS, `registerOneOffTask` s'exécute tout de suite, sans attendre
      // le réseau : seule une « processing task » respecte la contrainte.
      await workmanager.registerProcessingTask(
        taskName,
        taskName,
        constraints: whenConnected,
      );
    } else {
      await workmanager.registerOneOffTask(
        taskName,
        taskName,
        constraints: whenConnected,
        existingWorkPolicy: ExistingWorkPolicy.replace,
      );
    }
  }

  @override
  Future<void> cancel() => Workmanager().cancelByUniqueName(taskName);
}
