import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/domain/auth_repository.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/profile/domain/profile_repository.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';
import 'package:spotshare/features/spots/domain/geo_position.dart';
import 'package:spotshare/features/spots/domain/review.dart';
import 'package:spotshare/features/spots/domain/spot.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';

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
