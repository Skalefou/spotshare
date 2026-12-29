import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/core/l10n/l10n.dart';
import 'package:spotshare/features/profile/data/profile_data_providers.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';
import 'package:spotshare/features/profile/presentation/profile_providers.dart';
import 'package:spotshare/features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockProfileRepository profiles;
  late MockAvatarStorageRepository avatars;

  setUpAll(registerFallbacks);
  setUp(() {
    profiles = MockProfileRepository();
    avatars = MockAvatarStorageRepository();
  });

  /// L'écran fait `context.pop()` après succès : il faut un vrai GoRouter.
  Future<void> pumpEditScreen(
    WidgetTester tester, {
    UserProfile profile = testProfile,
  }) async {
    // Écran haut : tout le formulaire est visible sans défiler.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/edit',
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('home')),
        GoRoute(path: '/edit', builder: (_, _) => const EditProfileScreen()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          profileRepositoryProvider.overrideWithValue(profiles),
          avatarStorageRepositoryProvider.overrideWithValue(avatars),
          photoPickerProvider.overrideWithValue(FakePhotoPicker()),
          currentProfileProvider.overrideWith(
            (ref) => Stream.value(profile),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    // Simule une arrivée depuis l'accueil pour que `pop` soit possible.
    router.go('/');
    unawaited(router.push<void>('/edit'));
    await tester.pumpAndSettle();
  }

  Finder nameField() => find.widgetWithText(TextFormField, 'Display name');

  testWidgets('prefills the form with the current profile', (tester) async {
    await pumpEditScreen(tester);
    expect(find.widgetWithText(TextFormField, 'Ada'), findsOneWidget);
    expect(find.text('Coffee lover'), findsOneWidget);
  });

  testWidgets('rejects an empty name', (tester) async {
    await pumpEditScreen(tester);

    await tester.enterText(nameField(), '   ');
    await tester.tap(find.text('Save'));
    await tester.pump();

    expect(find.text('Please enter a name.'), findsOneWidget);
    verifyNever(() => profiles.updateProfile(any()));
  });

  testWidgets('saves trimmed values and selected categories, then closes', (
    tester,
  ) async {
    when(() => profiles.updateProfile(any())).thenAnswer((_) async {});
    await pumpEditScreen(tester);

    await tester.enterText(nameField(), '  Ada L.  ');
    await tester.tap(find.text('Urban park'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final saved =
        verify(() => profiles.updateProfile(captureAny())).captured.single
            as UserProfile;
    expect(saved.displayName, 'Ada L.');
    expect(saved.favoriteCategories, [SpotCategory.park]);
    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('stays on the screen and shows the error on failure', (
    tester,
  ) async {
    when(() => profiles.updateProfile(any()))
        .thenThrow(const PermissionFailure());
    await pumpEditScreen(tester);

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('You are not allowed to do this.'), findsOneWidget);
    expect(find.byType(EditProfileScreen), findsOneWidget);
  });

  testWidgets('uploads a new avatar picked from the gallery on save', (
    tester,
  ) async {
    when(() => profiles.updateProfile(any())).thenAnswer((_) async {});
    when(
      () => avatars.uploadAvatar(
        uid: any(named: 'uid'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    ).thenAnswer((_) async => 'https://example.com/new.jpg');
    await pumpEditScreen(tester);

    await tester.tap(find.byTooltip('Change profile photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gallery'));
    await tester.pumpAndSettle();
    // Aperçu local, rien n'est envoyé avant « Enregistrer ».
    expect(
      find.byWidgetPredicate(
        (w) => w is CircleAvatar && w.backgroundImage is MemoryImage,
      ),
      findsOneWidget,
    );
    verifyNever(
      () => avatars.uploadAvatar(
        uid: any(named: 'uid'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    );

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final saved = verify(() => profiles.updateProfile(captureAny()))
        .captured
        .single as UserProfile;
    expect(saved.avatarUrl, 'https://example.com/new.jpg');
  });

  testWidgets('removing the avatar saves a profile without photo', (
    tester,
  ) async {
    when(() => profiles.updateProfile(any())).thenAnswer((_) async {});
    await pumpEditScreen(
      tester,
      profile: testProfile.copyWith(avatarUrl: 'https://example.com/a.jpg'),
    );

    await tester.tap(find.byTooltip('Change profile photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove photo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final saved = verify(() => profiles.updateProfile(captureAny()))
        .captured
        .single as UserProfile;
    expect(saved.avatarUrl, isNull);
  });
}
