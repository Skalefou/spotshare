import 'dart:io';

import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_providers.dart';
import 'package:spotshare/core/data/firebase_providers.dart';
import 'package:spotshare/core/database/app_database_provider.dart';
import 'package:spotshare/features/auth/presentation/auth_providers.dart';
import 'package:spotshare/features/spots/data/pending/drift_pending_spot_repository.dart';
import 'package:spotshare/features/spots/data/pending/pending_photo_files.dart';
import 'package:spotshare/features/spots/data/spot_data_providers.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';
import 'package:spotshare/features/spots/domain/spot_draft.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/presentation/form/spot_form_providers.dart';
import 'package:spotshare/features/spots/presentation/sync/pending_spots_sync.dart';

import '../../helpers/fakes.dart';
import '../../helpers/test_database.dart';

/// Scénario complet du sujet (§ 2.6) avec les vraies couches domaine et
/// data : seuls Firestore, Storage et le réseau sont simulés.
void main() {
  setUpAll(registerFallbacks);

  test(
    'a spot created offline is published when the network returns',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      final firestore = FakeFirebaseFirestore();
      final database = createTestDatabase();
      final photos = await Directory.systemTemp.createTemp('offline_scenario');
      addTearDown(() => photos.delete(recursive: true));
      final connectivity = FakeConnectivityService(online: false);
      final storage = MockPhotoStorageRepository();
      when(
        () => storage.upload(
          uid: 'uid-1',
          spotId: any(named: 'spotId'),
          bytes: tinyPng,
          contentType: 'image/jpeg',
        ),
      ).thenAnswer((_) async => 'https://storage/photo.jpg');
      final container = ProviderContainer.test(
        overrides: [
          firebaseFirestoreProvider.overrideWithValue(firestore),
          appDatabaseProvider.overrideWithValue(database),
          pendingSpotRepositoryProvider.overrideWithValue(
            DriftPendingSpotRepository(
              database,
              PendingPhotoFiles(() async => photos),
            ),
          ),
          photoStorageRepositoryProvider.overrideWithValue(storage),
          connectivityServiceProvider.overrideWithValue(connectivity),
          authStateProvider.overrideWith((ref) => Stream.value(testUser)),
        ],
      )..listen(pendingSpotsSyncProvider, (_, _) {});

      // 1. Sans réseau : la photo et le spot restent sur l'appareil.
      final saved = await container.read(saveSpotProvider)(
        draft: SpotDraft(
          title: 'Belvédère',
          description: 'Vue sur tout Paris',
          category: SpotCategory.viewpoint,
          address: '48.87000, 2.38000',
          position: const GeoPosition(latitude: 48.87, longitude: 2.38),
          tags: const ['vue'],
          photos: [LocalPhoto(tinyPng)],
        ),
        authorId: 'uid-1',
        authorName: 'Ada',
      );
      final document = firestore.collection('spots').doc(saved.id);
      expect(saved.isPending, isTrue);
      expect((await document.get()).exists, isFalse);
      expect(photos.listSync(), hasLength(1));

      // 2. Le réseau revient : tout part sans action de l'utilisateur.
      connectivity.online = true;
      await container
          .read(pendingSpotRepositoryProvider)
          .watchPending('uid-1')
          .firstWhere((pending) => pending.isEmpty);
      // La suppression des fichiers suit celle de la base.
      await container.read(pendingSpotsSyncProvider.future);

      final published = (await document.get()).data()!;
      expect(published['title'], 'Belvédère');
      expect(published['photoUrls'], ['https://storage/photo.jpg']);
      expect(photos.listSync(), isEmpty);
    },
  );
}
