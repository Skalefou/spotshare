// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_preferences_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Instance de [SharedPreferences] chargée une seule fois dans `main()`.
///
/// Le provider lève une erreur par défaut : il DOIT être surchargé dans le
/// `ProviderScope` (`overrideWithValue`). Ça permet un accès synchrone
/// partout dans l'app, et une fausse instance dans les tests.

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Instance de [SharedPreferences] chargée une seule fois dans `main()`.
///
/// Le provider lève une erreur par défaut : il DOIT être surchargé dans le
/// `ProviderScope` (`overrideWithValue`). Ça permet un accès synchrone
/// partout dans l'app, et une fausse instance dans les tests.

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Instance de [SharedPreferences] chargée une seule fois dans `main()`.
  ///
  /// Le provider lève une erreur par défaut : il DOIT être surchargé dans le
  /// `ProviderScope` (`overrideWithValue`). Ça permet un accès synchrone
  /// partout dans l'app, et une fausse instance dans les tests.
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'70ef90bd70df9f89260fca9b542d9f8d25d8e3cb';
