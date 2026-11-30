import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/domain/usecases/sign_in_with_email.dart';
import 'package:spotshare/features/auth/domain/usecases/sign_in_with_google.dart';
import 'package:spotshare/features/auth/domain/usecases/sign_up_with_email.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockAuthRepository auth;
  late MockProfileRepository profiles;

  setUpAll(registerFallbacks);

  setUp(() {
    auth = MockAuthRepository();
    profiles = MockProfileRepository();
    when(() => profiles.ensureProfile(any())).thenAnswer((_) async {});
  });

  test('SignInWithEmail trims the email', () async {
    when(
      () => auth.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => testUser);

    await SignInWithEmail(auth)(email: ' ada@example.com ', password: 'secret');

    verify(
      () => auth.signInWithEmail(email: 'ada@example.com', password: 'secret'),
    ).called(1);
  });

  test('SignUpWithEmail creates the account then the profile', () async {
    when(
      () => auth.signUpWithEmail(
        displayName: any(named: 'displayName'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => testUser);

    final user = await SignUpWithEmail(auth, profiles)(
      displayName: ' Ada ',
      email: 'ada@example.com',
      password: 'secret',
    );

    expect(user, testUser);
    verifyInOrder([
      () => auth.signUpWithEmail(
            displayName: 'Ada',
            email: 'ada@example.com',
            password: 'secret',
          ),
      () => profiles.ensureProfile(testUser),
    ]);
  });

  test('SignUpWithEmail does not create a profile if sign-up fails', () async {
    when(
      () => auth.signUpWithEmail(
        displayName: any(named: 'displayName'),
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenThrow(const AuthFailure(AuthFailureReason.emailAlreadyInUse));

    await expectLater(
      SignUpWithEmail(auth, profiles)(
        displayName: 'Ada',
        email: 'ada@example.com',
        password: 'secret',
      ),
      throwsA(isA<AuthFailure>()),
    );
    verifyNever(() => profiles.ensureProfile(any()));
  });

  test('SignInWithGoogle ensures the profile exists', () async {
    when(() => auth.signInWithGoogle()).thenAnswer((_) async => testUser);

    await SignInWithGoogle(auth, profiles)();

    verify(() => profiles.ensureProfile(testUser)).called(1);
  });
}
