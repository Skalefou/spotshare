import '../../../core/data/firestore_failure_mapper.dart';
import '../../auth/domain/auth_user.dart';
import '../domain/profile_repository.dart';
import '../domain/user_profile.dart';
import 'profile_remote_data_source.dart';
import 'user_profile_dto.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._remote);

  final ProfileRemoteDataSource _remote;

  static const int _maxDisplayNameLength = 30;

  @override
  Stream<UserProfile?> watchProfile(String uid) => _remote
      .watch(uid)
      .map((dto) => dto?.toEntity())
      // Une erreur du flux (ex. permission refusée) devient un Failure.
      .handleError((Object error) => throw mapFirestoreError(error));

  @override
  Future<void> ensureProfile(AuthUser user) async {
    try {
      if (await _remote.exists(user.uid)) return;
      await _remote.create(
        UserProfileDto(
          uid: user.uid,
          displayName: _initialDisplayName(user),
          bio: '',
          avatarUrl: user.photoUrl,
          favoriteCategories: const [],
        ),
      );
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }

  @override
  Future<void> updateProfile(UserProfile profile) async {
    try {
      await _remote.update(UserProfileDto.fromEntity(profile));
    } on Object catch (error) {
      throw mapFirestoreError(error);
    }
  }

  /// Nom affiché par défaut : nom du compte, sinon début de l'e-mail.
  String _initialDisplayName(AuthUser user) {
    final name = (user.displayName?.trim().isNotEmpty ?? false)
        ? user.displayName!.trim()
        : user.email.split('@').first;
    return name.length > _maxDisplayNameLength
        ? name.substring(0, _maxDisplayNameLength)
        : name;
  }
}
