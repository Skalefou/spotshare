import 'package:cloud_firestore/cloud_firestore.dart';

import 'user_profile_dto.dart';

/// Accès brut à la collection Firestore `users`. Ne manipule que des DTO.
class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> _doc(String uid) =>
      _firestore.collection('users').doc(uid);

  Stream<UserProfileDto?> watch(String uid) => _doc(uid).snapshots().map(
        (snap) => snap.exists
            ? UserProfileDto.fromFirestore(snap.id, snap.data()!)
            : null,
      );

  Future<bool> exists(String uid) async => (await _doc(uid).get()).exists;

  Future<void> create(UserProfileDto dto) =>
      _doc(dto.uid).set(dto.toCreateMap());

  Future<void> update(UserProfileDto dto) =>
      _doc(dto.uid).update(dto.toUpdateMap());
}
