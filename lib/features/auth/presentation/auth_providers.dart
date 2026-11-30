import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../profile/data/profile_data_providers.dart';
import '../data/auth_data_providers.dart';
import '../domain/auth_user.dart';
import '../domain/usecases/sign_in_with_email.dart';
import '../domain/usecases/sign_in_with_google.dart';
import '../domain/usecases/sign_out.dart';
import '../domain/usecases/sign_up_with_email.dart';

part 'auth_providers.g.dart';

/// Utilisateur connecté en temps réel. `AsyncLoading` tant que Firebase
/// n'a pas restauré la session au démarrage.
@Riverpod(keepAlive: true)
Stream<AuthUser?> authState(Ref ref) =>
    ref.watch(authRepositoryProvider).authStateChanges();

@riverpod
SignInWithEmail signInWithEmail(Ref ref) =>
    SignInWithEmail(ref.watch(authRepositoryProvider));

@riverpod
SignUpWithEmail signUpWithEmail(Ref ref) => SignUpWithEmail(
      ref.watch(authRepositoryProvider),
      ref.watch(profileRepositoryProvider),
    );

@riverpod
SignInWithGoogle signInWithGoogle(Ref ref) => SignInWithGoogle(
      ref.watch(authRepositoryProvider),
      ref.watch(profileRepositoryProvider),
    );

@riverpod
SignOut signOut(Ref ref) => SignOut(ref.watch(authRepositoryProvider));
