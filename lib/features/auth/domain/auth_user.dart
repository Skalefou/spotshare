import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_user.freezed.dart';

/// Utilisateur authentifié, tel que vu par le domaine.
///
/// Ne contient que l'identité (fournie par Firebase Auth). Les données
/// éditables (bio, avatar…) sont dans `UserProfile` (feature profile).
@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
  }) = _AuthUser;
}
