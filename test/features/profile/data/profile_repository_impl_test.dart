import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/features/auth/domain/auth_user.dart';
import 'package:spotshare/features/profile/data/profile_remote_data_source.dart';
import 'package:spotshare/features/profile/data/profile_repository_impl.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';
import 'package:spotshare/features/spots/domain/spot_category.dart';

void main() {
  late FakeFirebaseFirestore firestore;
  late ProfileRepositoryImpl repository;

  setUp(() {
    // Firestore en mémoire : on teste le vrai mapping DTO ↔ documents.
    firestore = FakeFirebaseFirestore();
    repository = ProfileRepositoryImpl(ProfileRemoteDataSource(firestore));
  });

  Future<Map<String, dynamic>?> readDoc(String uid) async =>
      (await firestore.collection('users').doc(uid).get()).data();

  test('ensureProfile creates the profile on first sign-in', () async {
    await repository.ensureProfile(
      const AuthUser(
        uid: 'u1',
        email: 'ada@example.com',
        displayName: 'Ada',
        photoUrl: 'https://example.com/a.png',
      ),
    );

    final doc = await readDoc('u1');
    expect(doc?['displayName'], 'Ada');
    expect(doc?['bio'], '');
    expect(doc?['avatarUrl'], 'https://example.com/a.png');
    expect(doc?['createdAt'], isNotNull);
  });

  test('ensureProfile falls back to the email prefix as name', () async {
    await repository.ensureProfile(
      const AuthUser(uid: 'u2', email: 'grace@example.com'),
    );
    expect((await readDoc('u2'))?['displayName'], 'grace');
  });

  test('ensureProfile never overwrites an existing profile', () async {
    await firestore.collection('users').doc('u1').set({
      'displayName': 'Custom name',
      'bio': 'Hello',
      'favoriteCategories': <String>[],
    });

    await repository.ensureProfile(
      const AuthUser(uid: 'u1', email: 'ada@example.com', displayName: 'Ada'),
    );

    expect((await readDoc('u1'))?['displayName'], 'Custom name');
  });

  test('updateProfile then watchProfile round-trips categories', () async {
    await repository.ensureProfile(
      const AuthUser(uid: 'u1', email: 'ada@example.com', displayName: 'Ada'),
    );
    const updated = UserProfile(
      uid: 'u1',
      displayName: 'Ada L.',
      bio: 'Coffee',
      favoriteCategories: [SpotCategory.cafe, SpotCategory.park],
    );

    await repository.updateProfile(updated);

    expect(await repository.watchProfile('u1').first, updated);
  });

  test('watchProfile emits null when the profile does not exist', () async {
    expect(await repository.watchProfile('nobody').first, isNull);
  });

  test('unknown categories in Firestore are ignored', () async {
    await firestore.collection('users').doc('u3').set({
      'displayName': 'Linus',
      'bio': '',
      'favoriteCategories': ['cafe', 'spaceStation'],
    });

    final profile = await repository.watchProfile('u3').first;
    expect(profile?.favoriteCategories, [SpotCategory.cafe]);
  });
}
