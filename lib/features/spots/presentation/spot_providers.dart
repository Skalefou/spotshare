import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth/presentation/auth_providers.dart';

import '../data/spot_data_providers.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/usecases/submit_review.dart';
import '../domain/usecases/watch_recent_spots.dart';
import '../domain/usecases/watch_spot_details.dart';
import '../domain/usecases/watch_spot_reviews.dart';
import '../domain/usecases/watch_user_spots.dart';

part 'spot_providers.g.dart';

@riverpod
Stream<List<Spot>> recentSpots(Ref ref) =>
    WatchRecentSpots(ref.watch(spotRepositoryProvider))();

/// Spots créés par l'utilisateur connecté.
@riverpod
Stream<List<Spot>> mySpots(Ref ref) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(const []);
  return WatchUserSpots(ref.watch(spotRepositoryProvider))(uid);
}

/// Provider « family » : une instance par `spotId`, libérée
/// automatiquement quand plus aucun écran ne l'écoute (autoDispose).
@riverpod
Stream<Spot?> spotDetails(Ref ref, String spotId) =>
    WatchSpotDetails(ref.watch(spotRepositoryProvider))(spotId);

/// Avis séparés du spot : un nouvel avis ne reconstruit que la liste
/// des avis, pas toute la fiche.
@riverpod
Stream<List<Review>> spotReviews(Ref ref, String spotId) =>
    WatchSpotReviews(ref.watch(spotRepositoryProvider))(spotId);

/// Avis déjà laissé par l'utilisateur connecté (pré-remplit la notation).
@riverpod
Stream<Review?> myReview(Ref ref, String spotId) {
  final uid = ref.watch(authStateProvider.select((s) => s.value?.uid));
  if (uid == null) return Stream.value(null);
  return ref.watch(spotRepositoryProvider).watchUserReview(spotId, uid);
}

@riverpod
SubmitReview submitReview(Ref ref) =>
    SubmitReview(ref.watch(spotRepositoryProvider));
