import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/firebase_providers.dart';
import '../../../core/database/app_database_provider.dart';
import '../domain/background_sync_scheduler.dart';
import '../domain/geocoding_repository.dart';
import '../domain/pending_spot_repository.dart';
import '../domain/photo_picker.dart';
import '../domain/photo_storage_repository.dart';
import '../domain/spot_repository.dart';
import 'cloud_functions_geocoding_repository.dart';
import 'firebase_photo_storage_repository.dart';
import 'image_picker_photo_picker.dart';
import 'demo_spot_seeder.dart';
import 'local/spot_image_prefetcher.dart';
import 'local/spot_local_data_source.dart';
import 'pending/drift_pending_spot_repository.dart';
import 'pending/pending_photo_files.dart';
import 'spot_remote_data_source.dart';
import 'spot_repository_impl.dart';

part 'spot_data_providers.g.dart';

@Riverpod(keepAlive: true)
SpotRepository spotRepository(Ref ref) => SpotRepositoryImpl(
      SpotRemoteDataSource(ref.watch(firebaseFirestoreProvider)),
      SpotLocalDataSource(ref.watch(appDatabaseProvider)),
      // Même cache disque que les widgets `CachedNetworkImage`.
      SpotImagePrefetcher(
        // Accès différé : ce cache ne s'ouvre qu'au premier téléchargement.
        (url) =>
            CachedNetworkImageProvider.defaultCacheManager.getSingleFile(url),
      ),
    );

/// Outil de développement (mode debug uniquement).
@riverpod
DemoSpotSeeder demoSpotSeeder(Ref ref) =>
    DemoSpotSeeder(ref.watch(firebaseFirestoreProvider));

@Riverpod(keepAlive: true)
PhotoStorageRepository photoStorageRepository(Ref ref) =>
    FirebasePhotoStorageRepository(ref.watch(firebaseStorageProvider));

@Riverpod(keepAlive: true)
PendingSpotRepository pendingSpotRepository(Ref ref) =>
    DriftPendingSpotRepository(
      ref.watch(appDatabaseProvider),
      PendingPhotoFiles(_pendingPhotosDirectory),
    );

/// Fourni dans `main.dart`, comme `sharedPreferencesProvider` : il a besoin
/// du point d'entrée de la tâche de fond.
@Riverpod(keepAlive: true)
BackgroundSyncScheduler backgroundSyncScheduler(Ref ref) =>
    throw UnimplementedError('overridden in main.dart');

/// Dossier privé de l'application, que le système ne vide jamais
/// (contrairement au dossier temporaire ou au cache).
Future<Directory> _pendingPhotosDirectory() async {
  final support = await getApplicationSupportDirectory();
  return Directory('${support.path}/pending_photos');
}

@Riverpod(keepAlive: true)
GeocodingRepository geocodingRepository(Ref ref) =>
    CloudFunctionsGeocodingRepository(ref.watch(firebaseFunctionsProvider));

@Riverpod(keepAlive: true)
PhotoPicker photoPicker(Ref ref) => ImagePickerPhotoPicker();
