import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/connectivity/connectivity_providers.dart';
import '../../../../core/riverpod/ref_extensions.dart';
import '../../../profile/presentation/profile_providers.dart';
import '../../data/spot_data_providers.dart';
import '../../domain/geocoding_repository.dart';
import '../../domain/spot.dart';
import '../../domain/spot_draft.dart';
import '../../domain/usecases/prepare_spot_edit.dart';
import '../../domain/usecases/save_spot.dart';
import '../spot_providers.dart';
import '../sync/pending_spots_providers.dart';

part 'spot_form_providers.g.dart';

@riverpod
SaveSpot saveSpot(Ref ref) => SaveSpot(
  ref.watch(spotRepositoryProvider),
  ref.watch(pendingSpotRepositoryProvider),
  ref.watch(syncPendingSpotsProvider),
  ref.watch(connectivityServiceProvider),
);

/// Spot à modifier, ou `null` s'il n'existe pas (ou plus).
@riverpod
Future<SpotEdit?> spotEdit(Ref ref, String spotId) async {
  final prepare = PrepareSpotEdit(ref.watch(pendingSpotRepositoryProvider));
  final published = await ref.watch(spotDetailsProvider(spotId).future);
  return published == null ? null : prepare(published);
}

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

  /// Retourne le spot enregistré, ou `null` en cas d'échec
  /// (l'erreur est alors dans `state`).
  Future<SavedSpot?> save(SpotDraft draft, {Spot? existing}) async {
    state = const AsyncLoading();
    SavedSpot? saved;
    final result = await AsyncValue.guard(() async {
      final author = await ref.readFuture(currentAuthorProvider.future);
      saved = await ref.read(saveSpotProvider)(
        draft: draft,
        authorId: author.uid,
        authorName: author.name,
        existing: existing,
      );
    });
    if (!ref.mounted) return null;
    state = result;
    return result.hasError ? null : saved;
  }
}
