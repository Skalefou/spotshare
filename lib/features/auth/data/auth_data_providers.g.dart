// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Seul endroit qui choisit l'implémentation concrète du repository.
/// Le reste de l'app ne dépend que de l'interface [AuthRepository].

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

/// Seul endroit qui choisit l'implémentation concrète du repository.
/// Le reste de l'app ne dépend que de l'interface [AuthRepository].

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  /// Seul endroit qui choisit l'implémentation concrète du repository.
  /// Le reste de l'app ne dépend que de l'interface [AuthRepository].
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'258c0a3535dd5164c73f46db2fc0a771009082ae';
