// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).
/// `keepAlive` : utilisé dans toute l'app (auteur des commentaires, avis…).

@ProviderFor(currentProfile)
final currentProfileProvider = CurrentProfileProvider._();

/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).
/// `keepAlive` : utilisé dans toute l'app (auteur des commentaires, avis…).

final class CurrentProfileProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserProfile?>,
          UserProfile?,
          Stream<UserProfile?>
        >
    with $FutureModifier<UserProfile?>, $StreamProvider<UserProfile?> {
  /// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
  /// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).
  /// `keepAlive` : utilisé dans toute l'app (auteur des commentaires, avis…).
  CurrentProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentProfileHash();

  @$internal
  @override
  $StreamProviderElement<UserProfile?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<UserProfile?> create(Ref ref) {
    return currentProfile(ref);
  }
}

String _$currentProfileHash() => r'97b3080f900cc6e35ba071b2a247c6ae97c424b5';

@ProviderFor(updateProfile)
final updateProfileProvider = UpdateProfileProvider._();

final class UpdateProfileProvider
    extends $FunctionalProvider<UpdateProfile, UpdateProfile, UpdateProfile>
    with $Provider<UpdateProfile> {
  UpdateProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateProfileHash();

  @$internal
  @override
  $ProviderElement<UpdateProfile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UpdateProfile create(Ref ref) {
    return updateProfile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateProfile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateProfile>(value),
    );
  }
}

String _$updateProfileHash() => r'857952b1ce8a31371be354992d0c4eab1276dce0';

@ProviderFor(ensureProfile)
final ensureProfileProvider = EnsureProfileProvider._();

final class EnsureProfileProvider
    extends $FunctionalProvider<EnsureProfile, EnsureProfile, EnsureProfile>
    with $Provider<EnsureProfile> {
  EnsureProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ensureProfileProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ensureProfileHash();

  @$internal
  @override
  $ProviderElement<EnsureProfile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  EnsureProfile create(Ref ref) {
    return ensureProfile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(EnsureProfile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<EnsureProfile>(value),
    );
  }
}

String _$ensureProfileHash() => r'c1e021f6d70418a3e0bd48367a5b71b4e0a75126';

/// Auteur courant : nom et avatar du profil, à défaut ceux du compte.

@ProviderFor(currentAuthor)
final currentAuthorProvider = CurrentAuthorProvider._();

/// Auteur courant : nom et avatar du profil, à défaut ceux du compte.

final class CurrentAuthorProvider
    extends
        $FunctionalProvider<
          AsyncValue<AuthorInfo>,
          AuthorInfo,
          FutureOr<AuthorInfo>
        >
    with $FutureModifier<AuthorInfo>, $FutureProvider<AuthorInfo> {
  /// Auteur courant : nom et avatar du profil, à défaut ceux du compte.
  CurrentAuthorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentAuthorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentAuthorHash();

  @$internal
  @override
  $FutureProviderElement<AuthorInfo> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<AuthorInfo> create(Ref ref) {
    return currentAuthor(ref);
  }
}

String _$currentAuthorHash() => r'd3999b2f43b248d271908de0c2d2622df81a1ece';
