import 'package:freezed_annotation/freezed_annotation.dart';

import '../../spots/domain/spot_category.dart';

part 'user_profile.freezed.dart';

/// Profil public d'un utilisateur (document Firestore `users/{uid}`).
@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    required String displayName,
    @Default('') String bio,
    String? avatarUrl,
    /// Préférences de découverte : catégories de spots favorites.
    @Default(<SpotCategory>[]) List<SpotCategory> favoriteCategories,
  }) = _UserProfile;
}
