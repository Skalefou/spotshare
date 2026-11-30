import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/router/app_routes.dart';
import 'package:spotshare/core/router/auth_redirect.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';

import '../../helpers/fakes.dart';

void main() {
  String? redirect(AsyncValue<AuthUser?> state, String location) =>
      authRedirect(authState: state, location: location);

  test('shows the splash while the session is restored', () {
    expect(redirect(const AsyncLoading(), AppRoutes.feed), AppRoutes.splash);
    expect(redirect(const AsyncLoading(), AppRoutes.splash), isNull);
  });

  test('signed-out users are sent to sign-in', () {
    expect(redirect(const AsyncData(null), AppRoutes.profile), AppRoutes.signIn);
    expect(redirect(const AsyncData(null), AppRoutes.splash), AppRoutes.signIn);
    expect(redirect(const AsyncData(null), AppRoutes.signUp), isNull);
  });

  test('signed-in users leave auth pages for the feed', () {
    const signedIn = AsyncData<AuthUser?>(testUser);
    expect(redirect(signedIn, AppRoutes.signIn), AppRoutes.feed);
    expect(redirect(signedIn, AppRoutes.splash), AppRoutes.feed);
    expect(redirect(signedIn, AppRoutes.profile), isNull);
  });

  test('an auth stream error is treated as signed out', () {
    final error = AsyncError<AuthUser?>(Exception('boom'), StackTrace.empty);
    expect(redirect(error, AppRoutes.feed), AppRoutes.signIn);
  });
}
