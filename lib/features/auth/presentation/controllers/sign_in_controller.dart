import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failure.dart';
import '../auth_providers.dart';

part 'sign_in_controller.g.dart';

/// État de l'écran de connexion, modélisé par `AsyncValue<void>` :
/// - `AsyncData(null)` : état initial / au repos (formulaire utilisable) ;
/// - `AsyncLoading` : requête en cours (bouton désactivé + spinner) ;
/// - `AsyncError` : échec, l'écran affiche le message traduit.
/// En cas de succès, c'est le router qui quitte l'écran (il écoute
/// `authStateProvider`) : le controller n'a pas à naviguer.
@riverpod
class SignInController extends _$SignInController {
  @override
  FutureOr<void> build() {}

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) =>
      _run(
        () => ref.read(signInWithEmailProvider)(
          email: email,
          password: password,
        ),
      );

  Future<void> signInWithGoogle() =>
      _run(() => ref.read(signInWithGoogleProvider)());

  Future<void> _run(Future<Object?> Function() action) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await action();
    });
    // L'écran a pu être fermé pendant l'attente (connexion réussie).
    if (!ref.mounted) return;
    state = _ignoreCancellation(result);
  }
}

/// Fermer la feuille Google n'est pas une erreur à afficher.
AsyncValue<void> _ignoreCancellation(AsyncValue<void> result) =>
    switch (result) {
      AsyncError(
        error: AuthFailure(reason: AuthFailureReason.cancelled),
      ) =>
        const AsyncData(null),
      _ => result,
    };
