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
import 'package:spotshare/features/spots/domain/geocoding_repository.dart';
import 'package:spotshare/features/spots/domain/photo_picker.dart';
import 'package:spotshare/features/spots/domain/photo_storage_repository.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';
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
