import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/features/auth/data/auth_data_providers.dart';
import 'package:spotshare/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:spotshare/features/profile/data/profile_data_providers.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockAuthRepository auth;

  setUpAll(registerFallbacks);
  setUp(() => auth = MockAuthRepository());

  Future<void> pumpScreen(WidgetTester tester) => tester.pumpApp(
        const SignInScreen(),
        overrides: [
          authRepositoryProvider.overrideWithValue(auth),
          profileRepositoryProvider.overrideWithValue(MockProfileRepository()),
        ],
      );

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  Finder signInButton() => find.widgetWithText(FilledButton, 'Sign in');

  testWidgets('shows validation errors and does not call the repository', (
    tester,
  ) async {
    await pumpScreen(tester);

    await tester.tap(signInButton());
    await tester.pump();

    expect(find.text('Please enter your email.'), findsOneWidget);
    expect(find.text('Please enter your password.'), findsOneWidget);
    verifyNever(
      () => auth.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    );
  });

  testWidgets('validates in real time while typing', (tester) async {
    await pumpScreen(tester);

    await tester.enterText(field('Email'), 'not-an-email');
    await tester.pump();

    expect(find.text('This email address is not valid.'), findsOneWidget);
  });

  testWidgets('disables the button while loading, then shows the error', (
    tester,
  ) async {
    final completer = Completer<Never>();
    when(
      () => auth.signInWithEmail(
        email: any(named: 'email'),
        password: any(named: 'password'),
      ),
    ).thenAnswer((_) => completer.future);
    await pumpScreen(tester);

    await tester.enterText(field('Email'), 'ada@example.com');
    await tester.enterText(field('Password'), 'secret');
    await tester.tap(signInButton());
    await tester.pump();

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.completeError(
      const AuthFailure(AuthFailureReason.invalidCredentials),
    );
    await tester.pumpAndSettle();

    expect(find.text('Incorrect email or password.'), findsOneWidget);
  });
}
