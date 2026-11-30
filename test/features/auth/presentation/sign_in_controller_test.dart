import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/data/auth_data_providers.dart';
import 'package:spotshare/features/auth/presentation/controllers/sign_in_controller.dart';
import 'package:spotshare/features/profile/data/profile_data_providers.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockAuthRepository auth;
  late ProviderContainer container;

  setUpAll(registerFallbacks);

  setUp(() {
    auth = MockAuthRepository();
    final profiles = MockProfileRepository();
    when(() => profiles.ensureProfile(any())).thenAnswer((_) async {});
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        profileRepositoryProvider.overrideWithValue(profiles),
      ],
    );
    // Garde le provider (autoDispose) en vie pendant le test.
    container.listen(signInControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  void stubEmailSignIn(Future<void> Function() answer) {
    when(
      () => auth.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async {
      await answer();
      return testUser;
    });
  }

  Future<void> signIn() => container
      .read(signInControllerProvider.notifier)
      .signInWithEmail(email: 'ada@example.com', password: 'secret');

  test('initial state is idle data', () {
    expect(container.read(signInControllerProvider), const AsyncData<void>(null));
  });

  test('goes through loading then data on success', () async {
    stubEmailSignIn(() async {});
    final states = <AsyncValue<void>>[];
    container.listen(signInControllerProvider, (_, next) => states.add(next));

    await signIn();

    expect(states.first, isA<AsyncLoading<void>>());
    expect(states.last, isA<AsyncData<void>>());
  });

  test('exposes the failure on error', () async {
    stubEmailSignIn(
      () => throw const AuthFailure(AuthFailureReason.invalidCredentials),
    );

    await signIn();

    final state = container.read(signInControllerProvider);
    expect(state.error, isA<AuthFailure>());
  });

  test('a cancelled Google sign-in is not reported as an error', () async {
    when(() => auth.signInWithGoogle())
        .thenThrow(const AuthFailure(AuthFailureReason.cancelled));

    await container.read(signInControllerProvider.notifier).signInWithGoogle();

    expect(container.read(signInControllerProvider), isA<AsyncData<void>>());
  });
}
