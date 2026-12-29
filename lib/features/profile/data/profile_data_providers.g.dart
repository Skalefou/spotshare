// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

final class ProfileRepositoryProvider
    extends
        $FunctionalProvider<
          ProfileRepository,
          ProfileRepository,
          ProfileRepository
        >
    with $Provider<ProfileRepository> {
  ProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileRepository create(Ref ref) {
    return profileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRepository>(value),
    );
  }
}

String _$profileRepositoryHash() => r'4b56e0c33548a4c62a1dc10e405f460d1e10cb2a';

@ProviderFor(avatarStorageRepository)
final avatarStorageRepositoryProvider = AvatarStorageRepositoryProvider._();

final class AvatarStorageRepositoryProvider
    extends
        $FunctionalProvider<
          AvatarStorageRepository,
          AvatarStorageRepository,
          AvatarStorageRepository
        >
    with $Provider<AvatarStorageRepository> {
  AvatarStorageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarStorageRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarStorageRepositoryHash();

  @$internal
  @override
  $ProviderElement<AvatarStorageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AvatarStorageRepository create(Ref ref) {
    return avatarStorageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AvatarStorageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AvatarStorageRepository>(value),
    );
  }
}

String _$avatarStorageRepositoryHash() =>
    r'ab87ef6af52e8840cea6f199deb9cc6242699d82';
