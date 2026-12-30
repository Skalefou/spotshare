import 'firestore_failure_mapper.dart';

/// Exécute une écriture Firestore sans bloquer l'écran hors-ligne.
///
/// Firestore enregistre d'abord l'écriture sur l'appareil, puis l'envoie
/// dès que possible, même après un redémarrage de l'application. Mais son
/// `Future` ne se termine qu'à la réponse du serveur : sans réseau, il
/// attendrait indéfiniment.
///
/// On attend donc cette réponse au plus [patience] :
/// - en ligne, un refus (règles de sécurité) arrive avant et est signalé ;
/// - sinon, l'écriture est considérée comme acceptée. Si le serveur la
///   refuse plus tard, Firestore l'annule et les flux se mettent à jour.
Future<void> writeWithoutBlocking(
  Future<void> Function() write, {
  Duration patience = const Duration(seconds: 2),
}) async {
  // Certaines écritures (`add`) renvoient une valeur : on l'ignore ici pour
  // que `timeout` manipule un vrai `Future<void>`.
  Future<void> answer() async => await write();
  try {
    await answer().timeout(patience, onTimeout: () {});
  } on Object catch (error) {
    throw mapFirestoreError(error);
  }
}
