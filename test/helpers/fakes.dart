import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:mocktail/mocktail.dart';
import 'package:spotshare/core/connectivity/connectivity_service.dart';
import 'package:spotshare/features/auth/domain/auth_repository.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/profile/domain/avatar_storage_repository.dart';
import 'package:spotshare/features/profile/domain/profile_repository.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';
import 'package:spotshare/features/social/domain/comment.dart';
import 'package:spotshare/features/social/domain/share_service.dart';
import 'package:spotshare/features/social/domain/social_repositories.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/background_sync_scheduler.dart';
import 'package:spotshare/features/spots/domain/geocoding_repository.dart';
import 'package:spotshare/features/spots/domain/pending_spot.dart';
import 'package:spotshare/features/spots/domain/pending_spot_repository.dart';
import 'package:spotshare/features/spots/domain/photo_picker.dart';
import 'package:spotshare/features/spots/domain/photo_storage_repository.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';
import 'package:spotshare/features/spots/domain/spot_photo.dart';
import 'package:spotshare/features/spots/domain/spot_repository.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

const testUser = AuthUser(
  uid: 'uid-1',
  email: 'ada@example.com',
  displayName: 'Ada',
);

const testProfile = UserProfile(
  uid: 'uid-1',
  displayName: 'Ada',
  bio: 'Coffee lover',
);

/// À appeler dans `setUpAll` : mocktail a besoin d'une valeur par défaut
/// pour les types utilisés avec `any()`.
void registerFallbacks() {
  registerFallbackValue(testUser);
  registerFallbackValue(testProfile);
  registerFallbackValue(testComment());
  registerFallbackValue(testReview());
  registerFallbackValue(testSpot);
  registerFallbackValue(Uint8List(0));
  registerFallbackValue(const GeoPosition(latitude: 0, longitude: 0));
}

final testSpot = Spot(
  id: 'spot-1',
  title: 'Café des Volcans',
  description: 'Torréfaction maison.',
  category: SpotCategory.cafe,
  address: '12 rue des Martyrs, Paris',
  position: const GeoPosition(latitude: 48.879, longitude: 2.34),
  authorId: 'uid-1',
  authorName: 'Ada',
  createdAt: DateTime(2026, 11, 30),
  photoUrls: const ['https://example.com/1.jpg', 'https://example.com/2.jpg'],
  tags: const ['wifi', 'brunch'],
  ratingSum: 9,
  ratingCount: 2,
);

Review testReview({
  String authorId = 'uid-2',
  int rating = 4,
  String comment = 'Super café',
}) =>
    Review(
      authorId: authorId,
      authorName: 'Grace',
      rating: rating,
      comment: comment,
      createdAt: DateTime(2026, 11, 29),
    );

class MockFavoriteRepository extends Mock implements FavoriteRepository {}

class MockCommentRepository extends Mock implements CommentRepository {}

class MockSpotRepository extends Mock implements SpotRepository {}

Comment testComment({String id = 'c1', String text = 'Trop bien !'}) =>
    Comment(
      id: id,
      authorId: 'uid-2',
      authorName: 'Grace',
      text: text,
      createdAt: DateTime(2026, 11, 30),
    );

class MockPhotoStorageRepository extends Mock
    implements PhotoStorageRepository {}

/// File d'attente en mémoire (la version Drift a ses propres tests).
class FakePendingSpotRepository implements PendingSpotRepository {
  final Map<String, PendingSpot> _pending = {};
  final _bytes = <(String, int), Uint8List>{};
  final _changes = StreamController<void>.broadcast();

  Iterable<PendingSpot> get all => _pending.values;

  void _update(String id, PendingSpot Function(PendingSpot) change) {
    _pending[id] = change(_pending[id]!);
    _changes.add(null);
  }

  @override
  Future<void> add(
    Spot spot,
    List<SpotPhoto> photos, {
    bool isEdit = false,
    List<String> removedPhotoUrls = const [],
  }) async {
    _pending[spot.id] = PendingSpot(
      spot: spot,
      isEdit: isEdit,
      removedPhotoUrls: removedPhotoUrls,
      photos: [
        for (final (i, photo) in photos.indexed)
          PendingPhoto(
            spotId: spot.id,
            position: i,
            filePath: photo is LocalPhoto ? '/pending/${spot.id}/$i.jpg' : null,
            contentType: 'image/jpeg',
            uploadedUrl: photo is RemotePhoto ? photo.url : null,
          ),
      ],
    );
    for (final (i, photo) in photos.indexed) {
      if (photo is LocalPhoto) _bytes[(spot.id, i)] = photo.bytes;
    }
    _changes.add(null);
  }

  @override
  void refresh() => _changes.add(null);

  @override
  Future<PendingSpot?> find(String spotId) async => _pending[spotId];

  @override
  Future<List<PendingSpot>> getPending(String authorId) async => [
    for (final pending in _pending.values)
      if (pending.spot.authorId == authorId) pending,
  ];

  @override
  Stream<List<PendingSpot>> watchPending(String authorId) async* {
    yield await getPending(authorId);
    yield* _changes.stream.asyncMap((_) => getPending(authorId));
  }

  @override
  Future<Uint8List> readPhoto(PendingPhoto photo) async =>
      _bytes[(photo.spotId, photo.position)]!;

  @override
  Future<void> markPhotoUploaded(PendingPhoto photo, String url) async =>
      _update(
        photo.spotId,
        (pending) => pending.copyWith(
          photos: [
            for (final p in pending.photos)
              p.position == photo.position ? p.copyWith(uploadedUrl: url) : p,
          ],
        ),
      );

  @override
  Future<void> setStatus(String spotId, PendingSpotStatus status) async =>
      _update(spotId, (pending) => pending.copyWith(status: status));

  @override
  Future<void> remove(String spotId) async {
    _pending.remove(spotId);
    _changes.add(null);
  }
}

/// Retient si un envoi en tâche de fond est programmé.
class FakeBackgroundSyncScheduler implements BackgroundSyncScheduler {
  bool isScheduled = false;

  @override
  Future<void> schedule() async => isScheduled = true;

  @override
  Future<void> cancel() async => isScheduled = false;
}

class MockGeocodingRepository extends Mock implements GeocodingRepository {}

class MockShareService extends Mock implements ShareService {}

class MockAvatarStorageRepository extends Mock
    implements AvatarStorageRepository {}

class FakePhotoPicker implements PhotoPicker {
  @override
  Future<Uint8List?> pick(
    PhotoSource source, {
    double maxDimension = 1600,
  }) async =>
      tinyPng;
}

/// Connexion pilotée par le test : `connectivity.online = false`.
class FakeConnectivityService implements ConnectivityService {
  FakeConnectivityService({this._online = true});

  bool _online;
  final _changes = StreamController<bool>.broadcast();

  set online(bool value) {
    _online = value;
    _changes.add(value);
  }

  @override
  Future<bool> isOnline() async => _online;

  @override
  Stream<bool> watchIsOnline() async* {
    yield _online;
    yield* _changes.stream;
  }
}

/// Image PNG valide de 1×1 pixel (pour les tests de photos).
final Uint8List tinyPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);
