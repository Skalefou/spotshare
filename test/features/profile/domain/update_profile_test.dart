import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/profile/domain/avatar_change.dart';
import 'package:spotshare/features/profile/domain/usecases/update_profile.dart';
import 'package:spotshare/features/profile/domain/user_profile.dart';

import '../../../helpers/fakes.dart';

void main() {
  late MockProfileRepository profiles;
  late MockAvatarStorageRepository avatars;
  late UpdateProfile updateProfile;

  final withPhoto = testProfile.copyWith(avatarUrl: 'https://old.jpg');

  setUpAll(registerFallbacks);
  setUp(() {
    profiles = MockProfileRepository();
    avatars = MockAvatarStorageRepository();
    updateProfile = UpdateProfile(profiles, avatars);
    when(() => profiles.updateProfile(any())).thenAnswer((_) async {});
  });

  UserProfile saved() =>
      verify(() => profiles.updateProfile(captureAny())).captured.single
          as UserProfile;

  test('trims text fields and keeps the avatar by default', () async {
    await updateProfile(withPhoto.copyWith(displayName: '  Ada  '));

    final profile = saved();
    expect(profile.displayName, 'Ada');
    expect(profile.avatarUrl, 'https://old.jpg');
    verifyZeroInteractions(avatars);
  });

  test('uploads a new avatar before saving its url', () async {
    final bytes = Uint8List.fromList([1, 2, 3]);
    when(
      () => avatars.uploadAvatar(
        uid: any(named: 'uid'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    ).thenAnswer((_) async => 'https://new.jpg');

    await updateProfile(withPhoto, avatar: ReplaceAvatar(bytes));

    verify(
      () => avatars.uploadAvatar(
        uid: testProfile.uid,
        bytes: bytes,
        contentType: 'image/jpeg',
      ),
    ).called(1);
    expect(saved().avatarUrl, 'https://new.jpg');
  });

  test('removes the avatar', () async {
    await updateProfile(withPhoto, avatar: const RemoveAvatar());
    expect(saved().avatarUrl, isNull);
  });

  test('does not save the profile if the upload fails', () async {
    when(
      () => avatars.uploadAvatar(
        uid: any(named: 'uid'),
        bytes: any(named: 'bytes'),
        contentType: any(named: 'contentType'),
      ),
    ).thenThrow(Exception('offline'));

    await expectLater(
      updateProfile(withPhoto, avatar: ReplaceAvatar(Uint8List(1))),
      throwsException,
    );
    verifyNever(() => profiles.updateProfile(any()));
  });
}
