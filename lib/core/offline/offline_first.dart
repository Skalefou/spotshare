import 'dart:async';

import 'remote_snapshot.dart';

/// Combine cache local et serveur en un seul flux « offline-first ».
///
/// La base locale est la **seule source affichée** : les données du serveur
/// y sont enregistrées par [save], ce qui fait réémettre [local]. L'écran
/// reçoit donc le cache tout de suite, puis les mises à jour, et il
/// fonctionne de la même façon avec ou sans réseau.
///
/// Deux cas particuliers :
/// - cache vide au premier lancement : on attend la réponse du serveur
///   avant d'annoncer « aucune donnée » (sinon l'écran vide clignote) ;
/// - erreur du serveur : elle est ignorée si le cache a pu être affiché.
Stream<T> offlineFirst<T>({
  required Stream<T> local,
  required Stream<RemoteSnapshot<T>> remote,
  required Future<void> Function(RemoteSnapshot<T> snapshot) save,
  required bool Function(T value) isEmpty,
}) {
  late final StreamController<T> controller;
  StreamSubscription<T>? localSubscription;
  StreamSubscription<RemoteSnapshot<T>>? remoteSubscription;

  var remoteAnswered = false;
  // `null` tant que rien n'a été reçu / émis.
  bool? localIsEmpty;
  bool? shownIsEmpty;

  void show(T value) {
    shownIsEmpty = isEmpty(value);
    controller.add(value);
  }

  void onLocal(T value) {
    localIsEmpty = isEmpty(value);
    if (localIsEmpty == false || remoteAnswered) show(value);
  }

  void onRemoteSaved(RemoteSnapshot<T> snapshot) {
    remoteAnswered = true;
    // Rien en local ni sur le serveur : la base n'a pas changé, elle ne
    // réémettra pas. C'est donc ici qu'on annonce « aucune donnée ».
    final nothingAnywhere = localIsEmpty == true && isEmpty(snapshot.value);
    if (nothingAnywhere && shownIsEmpty != true) show(snapshot.value);
  }

  void onRemoteError(Object error, StackTrace stackTrace) {
    if (shownIsEmpty != false) controller.addError(error, stackTrace);
  }

  controller = StreamController<T>(
    onListen: () {
      localSubscription = local.listen(onLocal, onError: controller.addError);
      remoteSubscription = remote
          // asyncMap : les enregistrements se font un par un, dans l'ordre.
          .asyncMap((snapshot) async {
            await save(snapshot);
            return snapshot;
          })
          .listen(onRemoteSaved, onError: onRemoteError);
    },
    onPause: () {
      localSubscription?.pause();
      remoteSubscription?.pause();
    },
    onResume: () {
      localSubscription?.resume();
      remoteSubscription?.resume();
    },
    onCancel: () async {
      await localSubscription?.cancel();
      await remoteSubscription?.cancel();
    },
  );
  return controller.stream;
}
