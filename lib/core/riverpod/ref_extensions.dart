import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;

extension RefReadFuture on Ref {
  /// Attend la valeur d'un provider asynchrone depuis un controller.
  ///
  /// Riverpod 3 met en pause un provider qui n'a aucun écouteur : un simple
  /// `ref.read(provider.future)` pourrait alors ne jamais se terminer. On
  /// l'écoute donc le temps de l'attente, puis on libère l'abonnement.
  Future<T> readFuture<T>(ProviderListenable<Future<T>> provider) async {
    final subscription = listen(provider, (_, _) {});
    try {
      return await subscription.read();
    } finally {
      subscription.close();
    }
  }
}
