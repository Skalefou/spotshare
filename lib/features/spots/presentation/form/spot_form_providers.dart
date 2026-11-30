import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/riverpod/ref_extensions.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/geocoding_repository.dart';
import '../../domain/spot.dart';
import '../../domain/spot_draft.dart';
import '../../domain/usecases/save_spot.dart';

part 'spot_form_providers.g.dart';

@riverpod
SaveSpot saveSpot(Ref ref) => SaveSpot(
  ref.watch(spotRepositoryProvider),
  ref.watch(photoStorageRepositoryProvider),
);

/// Résultats de recherche d'adresse pour [query] (une instance par texte
/// saisi, libérée automatiquement quand la feuille se ferme).
@riverpod
Future<List<Place>> addressSearch(Ref ref, String query) {
  if (query.trim().length < 3) return Future.value(const []);
  return ref.watch(geocodingRepositoryProvider).search(query);
}

/// Enregistrement du formulaire (création si [spotId] est `null`).
@riverpod
class SaveSpotController extends _$SaveSpotController {
  @override
  FutureOr<void> build(String? spotId) {}

  /// Retourne l'id du spot enregistré, ou `null` en cas d'échec
  /// (l'erreur est alors dans `state`).
  Future<String?> save(SpotDraft draft, {Spot? existing}) async {
    state = const AsyncLoading();
    String? savedId;
    final result = await AsyncValue.guard(() async {
      final author = await ref.readFuture(currentAuthorProvider.future);
      savedId = await ref.read(saveSpotProvider)(
        draft: draft,
        authorId: author.uid,
        authorName: author.name,
        existing: existing,
      );
    });
    if (!ref.mounted) return null;
    state = result;
    return result.hasError ? null : savedId;
  }
}
