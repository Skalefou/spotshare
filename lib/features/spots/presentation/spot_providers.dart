import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/spot_data_providers.dart';
import '../domain/review.dart';
import '../domain/spot.dart';
import '../domain/usecases/watch_recent_spots.dart';
import '../domain/usecases/watch_spot_details.dart';
import '../domain/usecases/watch_spot_reviews.dart';

part 'spot_providers.g.dart';

@riverpod
Stream<List<Spot>> recentSpots(Ref ref) =>
    WatchRecentSpots(ref.watch(spotRepositoryProvider))();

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
