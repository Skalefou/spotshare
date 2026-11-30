import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/data/firebase_auth_repository.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockGoogleSignIn extends Mock implements GoogleSignIn {}

class MockUserCredential extends Mock implements UserCredential {}

class MockUser extends Mock implements User {}

void main() {
  late MockFirebaseAuth firebaseAuth;
  late MockUser firebaseUser;
  late FirebaseAuthRepository repository;

  setUp(() {
    firebaseAuth = MockFirebaseAuth();
    firebaseUser = MockUser();
    when(() => firebaseUser.uid).thenReturn('uid-1');
    when(() => firebaseUser.email).thenReturn('ada@example.com');
    when(() => firebaseUser.displayName).thenReturn('Ada');
    when(() => firebaseUser.photoURL).thenReturn(null);
    repository = FirebaseAuthRepository(firebaseAuth, MockGoogleSignIn());
  });

  const expectedUser = AuthUser(
    uid: 'uid-1',
    email: 'ada@example.com',
    displayName: 'Ada',
  );

  test('authStateChanges maps Firebase users to domain users', () {
    when(() => firebaseAuth.authStateChanges())
        .thenAnswer((_) => Stream.fromIterable([firebaseUser, null]));

    expect(
      repository.authStateChanges(),
      emitsInOrder([expectedUser, null]),
    );
  });

  test('signInWithEmail returns the signed-in user', () async {
    final credential = MockUserCredential();
    when(() => credential.user).thenReturn(firebaseUser);
    when(
      () => firebaseAuth.signInWithEmailAndPassword(
        email: 'ada@example.com',
        password: 'secret',
      ),
    ).thenAnswer((_) async => credential);

    final user = await repository.signInWithEmail(
      email: 'ada@example.com',
      password: 'secret',
    );

    expect(user, expectedUser);
  });

  test('signInWithEmail converts Firebase errors to AuthFailure', () async {
    when(
      () => firebaseAuth.signInWithEmailAndPassword(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenThrow(FirebaseAuthException(code: 'invalid-credential'));

    await expectLater(
      repository.signInWithEmail(email: 'a@b.co', password: 'wrong!'),
      throwsA(
        isA<AuthFailure>().having(
          (f) => f.reason,
          'reason',
          AuthFailureReason.invalidCredentials,
        ),
      ),
    );
  });

  test('signUpWithEmail sets the display name', () async {
    final credential = MockUserCredential();
    when(() => credential.user).thenReturn(firebaseUser);
    when(() => firebaseUser.displayName).thenReturn(null);
    when(() => firebaseUser.updateDisplayName(any())).thenAnswer((_) async {});
    when(
      () => firebaseAuth.createUserWithEmailAndPassword(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) async => credential);

    final user = await repository.signUpWithEmail(
      displayName: 'Ada',
      email: 'ada@example.com',
      password: 'secret',
    );

    verify(() => firebaseUser.updateDisplayName('Ada')).called(1);
    expect(user.displayName, 'Ada');
  });
}
