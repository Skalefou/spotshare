import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/error/failure.dart';
import '../../auth/presentation/auth_providers.dart';
import '../data/profile_data_providers.dart';
import '../domain/usecases/ensure_profile.dart';
import '../domain/usecases/update_profile.dart';
import '../domain/user_profile.dart';

part 'profile_providers.g.dart';

/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).
/// `keepAlive` : utilisé dans toute l'app (auteur des commentaires, avis…).
@Riverpod(keepAlive: true)
Stream<UserProfile?> currentProfile(Ref ref) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(profileRepositoryProvider).watchProfile(uid);
}

@riverpod
UpdateProfile updateProfile(Ref ref) =>
    UpdateProfile(
      ref.watch(profileRepositoryProvider),
      ref.watch(avatarStorageRepositoryProvider),
    );

@riverpod
EnsureProfile ensureProfile(Ref ref) =>
    EnsureProfile(ref.watch(profileRepositoryProvider));

/// Identité publique sous laquelle l'utilisateur signe ses contenus.
typedef AuthorInfo = ({String uid, String name, String? avatarUrl});

/// Auteur courant : nom et avatar du profil, à défaut ceux du compte.
@Riverpod(keepAlive: true)
Future<AuthorInfo> currentAuthor(Ref ref) async {
  // `.future` : attend la restauration de session si elle est en cours.
  final user = await ref.watch(authStateProvider.future);
  if (user == null) throw const PermissionFailure('not signed in');
  final profile = await ref.watch(currentProfileProvider.future);
  return (
    uid: user.uid,
    name: profile?.displayName ??
        user.displayName ??
        user.email.split('@').first,
    avatarUrl: profile?.avatarUrl ?? user.photoUrl,
  );
}
