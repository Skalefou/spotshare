// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_profile_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Enregistrement du profil. `AsyncData` au repos, `AsyncLoading` pendant
/// l'envoi, `AsyncError` en cas d'échec.

@ProviderFor(EditProfileController)
final editProfileControllerProvider = EditProfileControllerProvider._();

/// Enregistrement du profil. `AsyncData` au repos, `AsyncLoading` pendant
/// l'envoi, `AsyncError` en cas d'échec.
final class EditProfileControllerProvider
    extends $AsyncNotifierProvider<EditProfileController, void> {
  /// Enregistrement du profil. `AsyncData` au repos, `AsyncLoading` pendant
  /// l'envoi, `AsyncError` en cas d'échec.
  EditProfileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editProfileControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editProfileControllerHash();

  @$internal
  @override
  EditProfileController create() => EditProfileController();
}

String _$editProfileControllerHash() =>
    r'036d4412cbe2bcf5afa26baf534a0ea75c1b2e27';

/// Enregistrement du profil. `AsyncData` au repos, `AsyncLoading` pendant
/// l'envoi, `AsyncError` en cas d'échec.

abstract class _$EditProfileController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
