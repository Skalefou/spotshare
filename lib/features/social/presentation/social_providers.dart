import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/presentation/auth_providers.dart';
import '../data/social_data_providers.dart';
import '../domain/comment.dart';
import '../domain/usecases/add_comment.dart';
import '../domain/usecases/share_spot.dart';
import '../domain/usecases/toggle_favorite.dart';

part 'social_providers.g.dart';

/// Ids des spots favoris de l'utilisateur connecté.
@Riverpod(keepAlive: true)
Stream<Set<String>> favoriteSpotIds(Ref ref) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(const {});
  return ref.watch(favoriteRepositoryProvider).watchFavoriteSpotIds(uid);
}

/// `true` si [spotId] est en favori.
///
/// C'est la clé des rebuilds chirurgicaux : ce provider ne notifie que si
/// CE booléen change. Liker un spot ne reconstruit que son propre cœur,
/// pas les autres cartes ni la page.
@riverpod
bool isFavorite(Ref ref, String spotId) => ref.watch(
      favoriteSpotIdsProvider.select(
        (ids) => ids.value?.contains(spotId) ?? false,
      ),
    );

@riverpod
Stream<List<Comment>> spotComments(Ref ref, String spotId) =>
    ref.watch(commentRepositoryProvider).watchComments(spotId);

@riverpod
ToggleFavorite toggleFavorite(Ref ref) =>
    ToggleFavorite(ref.watch(favoriteRepositoryProvider));

@riverpod
AddComment addComment(Ref ref) =>
    AddComment(ref.watch(commentRepositoryProvider));

@riverpod
ShareSpot shareSpot(Ref ref) => ShareSpot(ref.watch(shareServiceProvider));
