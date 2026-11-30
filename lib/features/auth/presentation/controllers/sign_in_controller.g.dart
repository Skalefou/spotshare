// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// État de l'écran de connexion, modélisé par `AsyncValue<void>` :
/// - `AsyncData(null)` : état initial / au repos (formulaire utilisable) ;
/// - `AsyncLoading` : requête en cours (bouton désactivé + spinner) ;
/// - `AsyncError` : échec, l'écran affiche le message traduit.
/// En cas de succès, c'est le router qui quitte l'écran (il écoute
/// `authStateProvider`) : le controller n'a pas à naviguer.

@ProviderFor(SignInController)
final signInControllerProvider = SignInControllerProvider._();

/// État de l'écran de connexion, modélisé par `AsyncValue<void>` :
/// - `AsyncData(null)` : état initial / au repos (formulaire utilisable) ;
/// - `AsyncLoading` : requête en cours (bouton désactivé + spinner) ;
/// - `AsyncError` : échec, l'écran affiche le message traduit.
/// En cas de succès, c'est le router qui quitte l'écran (il écoute
/// `authStateProvider`) : le controller n'a pas à naviguer.
final class SignInControllerProvider
    extends $AsyncNotifierProvider<SignInController, void> {
  /// État de l'écran de connexion, modélisé par `AsyncValue<void>` :
  /// - `AsyncData(null)` : état initial / au repos (formulaire utilisable) ;
  /// - `AsyncLoading` : requête en cours (bouton désactivé + spinner) ;
  /// - `AsyncError` : échec, l'écran affiche le message traduit.
  /// En cas de succès, c'est le router qui quitte l'écran (il écoute
  /// `authStateProvider`) : le controller n'a pas à naviguer.
  SignInControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signInControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signInControllerHash();

  @$internal
  @override
  SignInController create() => SignInController();
}

String _$signInControllerHash() => r'3ae099c9210b9b6dbd67cdcc00b799bb70856445';

/// État de l'écran de connexion, modélisé par `AsyncValue<void>` :
/// - `AsyncData(null)` : état initial / au repos (formulaire utilisable) ;
/// - `AsyncLoading` : requête en cours (bouton désactivé + spinner) ;
/// - `AsyncError` : échec, l'écran affiche le message traduit.
/// En cas de succès, c'est le router qui quitte l'écran (il écoute
/// `authStateProvider`) : le controller n'a pas à naviguer.

abstract class _$SignInController extends $AsyncNotifier<void> {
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
