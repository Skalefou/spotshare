import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/auth/domain/auth_repository.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/profile/domain/profile_repository.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';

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
