// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).

@ProviderFor(currentProfile)
final currentProfileProvider = CurrentProfileProvider._();

/// Profil de l'utilisateur connecté, mis à jour en temps réel (Firestore).
/// Se réabonne automatiquement si l'utilisateur change (watch sur l'uid).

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
  CurrentProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentProfileProvider',
        isAutoDispose: true,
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

String _$currentProfileHash() => r'e4a6c89a2c8a3d65a18daa274550ce1e3f86b230';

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
