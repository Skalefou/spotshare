/// Programme l'envoi des spots en attente quand l'application est fermée.
abstract interface class BackgroundSyncScheduler {
  /// Demande au système de lancer l'envoi dès que le réseau est disponible.
  /// C'est lui qui choisit le moment exact.
  Future<void> schedule();

  Future<void> cancel();
}
