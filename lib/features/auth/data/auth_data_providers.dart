import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/firebase_providers.dart';
import '../domain/auth_repository.dart';
import 'firebase_auth_repository.dart';

part 'auth_data_providers.g.dart';

/// Seul endroit qui choisit l'implémentation concrète du repository.
/// Le reste de l'app ne dépend que de l'interface [AuthRepository].
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => FirebaseAuthRepository(
      ref.watch(firebaseAuthProvider),
      ref.watch(googleSignInProvider),
    );
