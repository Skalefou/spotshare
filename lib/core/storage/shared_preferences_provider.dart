import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_preferences_provider.g.dart';

/// Instance de [SharedPreferences] chargée une seule fois dans `main()`.
///
/// Le provider lève une erreur par défaut : il DOIT être surchargé dans le
/// `ProviderScope` (`overrideWithValue`). Ça permet un accès synchrone
/// partout dans l'app, et une fausse instance dans les tests.
@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('sharedPreferencesProvider must be overridden');
