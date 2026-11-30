// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// État de l'écran d'inscription (même principe que `SignInController`).

@ProviderFor(SignUpController)
final signUpControllerProvider = SignUpControllerProvider._();

/// État de l'écran d'inscription (même principe que `SignInController`).
final class SignUpControllerProvider
    extends $AsyncNotifierProvider<SignUpController, void> {
  /// État de l'écran d'inscription (même principe que `SignInController`).
  SignUpControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signUpControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signUpControllerHash();

  @$internal
  @override
  SignUpController create() => SignUpController();
}

String _$signUpControllerHash() => r'cc43a36fdabc4f09dc6235861d2bdbf5e0e74632';

/// État de l'écran d'inscription (même principe que `SignInController`).

abstract class _$SignUpController extends $AsyncNotifier<void> {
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
