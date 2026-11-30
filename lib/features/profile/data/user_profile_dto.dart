import 'package:cloud_firestore/cloud_firestore.dart';

import '../../spots/domain/spot_category.dart';
import '../domain/user_profile.dart';

/// Représentation Firestore d'un profil (document `users/{uid}`).
///
/// Le DTO connaît le format de stockage (noms des champs, Timestamp…) ;
/// l'entité [UserProfile] du domaine, elle, l'ignore. Le mapping se fait
/// dans [toEntity] / [UserProfileDto.fromEntity].
class UserProfileDto {
  const UserProfileDto({
    required this.uid,
    required this.displayName,
    required this.bio,
    required this.favoriteCategories,
    this.avatarUrl,
    this.createdAt,
  });

  factory UserProfileDto.fromFirestore(String uid, Map<String, dynamic> data) {
    return UserProfileDto(
      uid: uid,
      displayName: data['displayName'] as String? ?? '',
      bio: data['bio'] as String? ?? '',
      avatarUrl: data['avatarUrl'] as String?,
      favoriteCategories: List<String>.from(
        data['favoriteCategories'] as List<dynamic>? ?? const <String>[],
      ),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  factory UserProfileDto.fromEntity(UserProfile profile) => UserProfileDto(
        uid: profile.uid,
        displayName: profile.displayName,
        bio: profile.bio,
        avatarUrl: profile.avatarUrl,
        favoriteCategories: [
          for (final category in profile.favoriteCategories) category.name,
        ],
      );

  final String uid;
  final String displayName;
  final String bio;
  final String? avatarUrl;
  final List<String> favoriteCategories;
  final DateTime? createdAt;

  /// Champs modifiables par l'utilisateur (doit correspondre aux règles
  /// Firestore : voir `firestore.rules`).
  Map<String, Object?> toUpdateMap() => {
        'displayName': displayName,
        'bio': bio,
        'avatarUrl': avatarUrl,
        'favoriteCategories': favoriteCategories,
      };

  /// Document complet à la création : la date est fixée par le serveur.
  Map<String, Object?> toCreateMap() => {
        ...toUpdateMap(),
        'createdAt': FieldValue.serverTimestamp(),
      };

  UserProfile toEntity() => UserProfile(
        uid: uid,
        displayName: displayName,
        bio: bio,
        avatarUrl: avatarUrl,
        // Les valeurs inconnues sont ignorées plutôt que de faire planter.
        favoriteCategories: favoriteCategories
            .map(SpotCategory.tryParse)
            .nonNulls
            .toList(),
      );
}
