import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/presentation/auth_providers.dart';
import '../data/profile_data_providers.dart';
import '../domain/usecases/ensure_profile.dart';
import '../domain/usecases/update_profile.dart';
import '../domain/user_profile.dart';

part 'profile_providers.g.dart';

/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).
@riverpod
Stream<UserProfile?> currentProfile(Ref ref) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(profileRepositoryProvider).watchProfile(uid);
}

@riverpod
UpdateProfile updateProfile(Ref ref) =>
    UpdateProfile(ref.watch(profileRepositoryProvider));

@riverpod
EnsureProfile ensureProfile(Ref ref) =>
    EnsureProfile(ref.watch(profileRepositoryProvider));
