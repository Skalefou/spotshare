import '../../auth/domain/auth_user.dart';
import 'user_profile.dart';

/// Contrat d'accès aux profils utilisateurs.
abstract interface class ProfileRepository {
  /// Suit le profil en temps réel (`null` s'il n'existe pas encore).
  Stream<UserProfile?> watchProfile(String uid);

  /// Crée le profil à partir de l'identité si absent (1re connexion).
  /// Ne modifie rien si le profil existe déjà.
  Future<void> ensureProfile(AuthUser user);

  Future<void> updateProfile(UserProfile profile);
}
