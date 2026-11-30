import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../auth_providers.dart';

part 'sign_up_controller.g.dart';

/// État de l'écran d'inscription (même principe que `SignInController`).
@riverpod
class SignUpController extends _$SignUpController {
  @override
  FutureOr<void> build() {}

  Future<void> signUp({
    required String displayName,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await ref.read(signUpWithEmailProvider)(
        displayName: displayName,
        email: email,
        password: password,
      );
    });
    if (!ref.mounted) return;
    state = result;
  }
}
