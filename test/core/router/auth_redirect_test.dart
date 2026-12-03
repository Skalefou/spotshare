import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/router/app_routes.dart';
import 'package:spotshare/core/router/auth_redirect.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';

import '../../helpers/fakes.dart';

void main() {
  String? redirect(AsyncValue<AuthUser?> state, String location) =>
      authRedirect(authState: state, uri: Uri.parse(location));

  const signedOut = AsyncData<AuthUser?>(null);
  const signedIn = AsyncData<AuthUser?>(testUser);

  test('shows the splash while the session is restored', () {
    expect(redirect(const AsyncLoading(), AppRoutes.feed), AppRoutes.splash);
    expect(redirect(const AsyncLoading(), AppRoutes.splash), isNull);
  });

  test('signed-out users are sent to sign-in', () {
    expect(redirect(signedOut, AppRoutes.splash), AppRoutes.signIn);
    expect(redirect(signedOut, AppRoutes.feed), AppRoutes.signIn);
    expect(redirect(signedOut, AppRoutes.signUp), isNull);
  });

  test('signed-in users leave auth pages for the feed', () {
    expect(redirect(signedIn, AppRoutes.signIn), AppRoutes.feed);
    expect(redirect(signedIn, AppRoutes.splash), AppRoutes.feed);
    expect(redirect(signedIn, AppRoutes.profile), isNull);
  });

  test('an auth stream error is treated as signed out', () {
    final error = AsyncError<AuthUser?>(Exception('boom'), StackTrace.empty);
    expect(redirect(error, AppRoutes.feed), AppRoutes.signIn);
  });

  group('deep links', () {
    const link = '/spot/abc';

    test('the requested page survives the splash and the sign-in', () {
      // Démarrage à froid : session en cours de restauration.
      final splash = redirect(const AsyncLoading(), link);
      expect(splash, '/splash?from=%2Fspot%2Fabc');

      // Pas connecté : le `from` est transmis à l'écran de connexion…
      final signIn = redirect(signedOut, splash!);
      expect(signIn, '/sign-in?from=%2Fspot%2Fabc');
      expect(redirect(signedOut, signIn!), isNull);

      // … puis, une fois connecté, on rouvre le spot.
      expect(redirect(signedIn, signIn), link);
    });

    test('a restored session goes straight to the requested page', () {
      expect(redirect(signedIn, '/splash?from=%2Fspot%2Fabc'), link);
      expect(redirect(signedIn, link), isNull);
    });

    test('external targets in `from` are ignored', () {
      expect(
        redirect(signedIn, '/sign-in?from=https%3A%2F%2Fevil.com'),
        AppRoutes.feed,
      );
      expect(
        redirect(signedIn, '/sign-in?from=%2F%2Fevil.com'),
        AppRoutes.feed,
      );
    });
  });
}
